local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.guild_context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.data_storage"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = _G
L8_1 = {}
L8_1.bg = "bg_blue"
L8_1.fg = "icon_swords_white"
L7_1.default_guild_badge = L8_1
L7_1 = L0_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)
L8_1 = "[guild]"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 == "table"
  return L1_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._ctx = A1_2
  A0_2.guild_delegate = nil
  A0_2.msg_delegate = nil
  A0_2.event_delegate = nil
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L2_2 = A1_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.subscribe_global_events
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  A0_2._last_received_message_time = 0
end

L7_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2
  L1_2 = {}
  A0_2.chat_history = L1_2
  A0_2._last_received_message_time = 0
  A0_2.id = nil
  A0_2.info = nil
  A0_2.self_guild_info = nil
  L1_2 = {}
  A0_2.duels = L1_2
end

L7_1.reset = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.id
  L2_2 = A0_2
  L1_2 = A0_2.pending_join_request
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 ~= nil and L1_2
  return L1_2
end

L7_1.is_joined = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._get_guild_info_wait
  return L1_2
end

L7_1.waiting_guild_info = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.waiting_guild_info
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = A0_2.self_guild_info
      return L1_2
    end
  end
end

L7_1.get_cached_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.id
    L2_2 = L2_2 == A1_2
  end
  return L2_2
end

L7_1.is_my_guild = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L8_1
  L6_2 = "load_state"
  L7_2 = L0_1.tostring
  L8_2 = A1_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if A1_2 then
    L4_2 = A0_2.id
    if L4_2 then
      L4_2 = A0_2.id
      L5_2 = A1_2.id
      if L4_2 == L5_2 then
        L4_2 = A0_2.info
        if L4_2 then
          L4_2 = A0_2.info
          L4_2 = L4_2.role
          L5_2 = A1_2.role
          if L4_2 == L5_2 then
            A0_2.info = A1_2
            if A2_2 then
              L5_2 = A0_2
              L4_2 = A0_2.load_world
              L6_2 = A2_2
              L7_2 = A3_2
              L4_2(L5_2, L6_2, L7_2)
            end
            return
          end
        end
      end
    end
  end
  L4_2 = false
  L5_2 = A0_2.id
  if L5_2 then
    if A1_2 then
      L5_2 = A1_2.id
      L6_2 = A0_2.id
      if L5_2 == L6_2 then
        goto lbl_49
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.chat_release
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.reset
    L5_2(L6_2)
    L4_2 = true
  end
  ::lbl_49::
  if A1_2 then
    L5_2 = A1_2.id
    if L5_2 then
      L4_2 = false
      L5_2 = A1_2.id
      A0_2.id = L5_2
      A0_2.info = A1_2
      L5_2 = A1_2.room
      if not L5_2 then
        L5_2 = "squad_"
        L6_2 = A0_2.id
        L5_2 = L5_2 .. L6_2
      end
      L6_2 = A0_2.info
      L6_2 = L6_2.role
      L7_2 = L1_1.guild_member_role
      L7_2 = L7_2.apprentice
      if L6_2 ~= L7_2 then
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = L8_1
        L8_2 = "joined"
        L6_2(L7_2, L8_2)
        L6_2 = A0_2._ctx
        L7_2 = L6_2
        L6_2 = L6_2.get_user_profile_data
        L8_2 = "last_chat_messages"
        L6_2 = L6_2(L7_2, L8_2)
        if not L6_2 then
          L7_2 = {}
          L6_2 = L7_2
          L7_2 = A0_2._ctx
          L8_2 = L7_2
          L7_2 = L7_2.set_user_profile_data
          L9_2 = "last_chat_messages"
          L10_2 = L6_2
          L7_2(L8_2, L9_2, L10_2)
        end
        L7_2 = L6_2.guild
        if not L7_2 then
          L7_2 = A0_2._ctx
          L8_2 = L7_2
          L7_2 = L7_2.server_time
          L7_2 = L7_2(L8_2)
          L6_2.guild = L7_2
        end
        L8_2 = A0_2
        L7_2 = A0_2.chat_init
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        L7_2 = application
        L7_2 = L7_2.thread
        L8_2 = L7_2
        L7_2 = L7_2.AddThread
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.get_guild_info
          L2_3 = A0_2.id
          L3_3 = "main"
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L7_2(L8_2, L9_2)
        if A2_2 then
          L8_2 = A0_2
          L7_2 = A0_2.load_world
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
        L7_2 = A0_2._ctx
        L8_2 = L7_2
        L7_2 = L7_2.on_guild_joined
        L7_2(L8_2)
      end
  end
  else
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = L8_1
    L7_2 = "kicked"
    L5_2(L6_2, L7_2)
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.reset_context
    L5_2(L6_2)
    L5_2 = A0_2._ctx
    L5_2 = L5_2.smartfox
    L6_2 = L5_2
    L5_2 = L5_2.set_user_variables
    L7_2 = {}
    L7_2.squad_name = ""
    L7_2.squad_id = 0
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2.id
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.preload_random_guilds_for_join
    L5_2(L6_2)
  end
end

L7_1.load_state = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L4_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.create_model
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

L7_1.create_guild_model = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.set_data_storage
  L5_2 = L4_1
  L6_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_world_id
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A1_2 and A2_2 then
    L3_2 = L5_1.current_scene
    L4_2 = L3_2
    L3_2 = L3_2.process_events
    L5_2 = {}
    L5_2.guild_world_changed = true
    L3_2(L4_2, L5_2)
  end
end

L7_1.load_world = L10_1

function L10_1(A0_2, A1_2)
  A0_2.world_id = A1_2
end

L7_1.update_world_id = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.self_guild_info
  if L1_2 then
    L1_2 = A0_2._ctx
    L2_2 = L1_2
    L1_2 = L1_2.process_guild_info
    L3_2 = A0_2.self_guild_info
    L1_2(L2_2, L3_2)
  end
end

L7_1.update_self_guild = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.self_guild_info
  if L1_2 then
    L1_2 = A0_2.self_guild_info
    L1_2 = L1_2.name
    return L1_2
  end
  L1_2 = nil
  return L1_2
end

L7_1.get_name = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.self_guild_info
    if L1_2 then
      L1_2 = A0_2.self_guild_info
      L1_2 = L1_2.badge
      if L1_2 then
        goto lbl_21
      end
    end
    L1_2 = A0_2.info
    if L1_2 then
      L1_2 = A0_2.info
      L1_2 = L1_2.badge
      if L1_2 then
        goto lbl_21
      end
    end
    L1_2 = _G
    L1_2 = L1_2.default_guild_badge
    ::lbl_21::
    return L1_2
  end
  L1_2 = nil
  return L1_2
end

L7_1.get_badge = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  if A0_2 then
    A0_2.mode = A1_2
    L2_2 = A0_2.mode
    if L2_2 then
      L2_2 = {}
      L3_2 = A0_2.mode
      L2_2[L3_2] = true
      A0_2.has_data = L2_2
    else
      L2_2 = {}
      L2_2.main = true
      L2_2.activity = true
      L2_2.souls = true
      A0_2.has_data = L2_2
    end
  end
end

L7_1.add_has_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = assert
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  A2_2.squad_id = A0_2
  L4_2 = {}
  L4_2.cmd = "squad_get_info"
  L4_2.params = A2_2
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L3_2.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2.at = L5_2
  L5_2 = L3_2.instance
  L6_2 = L5_2
  L5_2 = L5_2.exec_server_command
  L7_2 = L4_2
  L8_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L7_1.process_squad_reponse
  L8_2 = L5_2
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_1.add_has_data
  L9_2 = L7_2
  L10_2 = A2_2.type
  L8_2(L9_2, L10_2)
  return L7_2
end

L7_1.load_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A0_2 then
    L3_2 = A1_2.squads
    if L3_2 then
      L3_2 = A1_2.squads
      L4_2 = tostring
      L5_2 = A2_2
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L4_2 = log
        L4_2 = L4_2.debug
        L5_2 = L8_1
        L6_2 = "process_squad_reponse"
        L7_2 = A2_2
        L4_2(L5_2, L6_2, L7_2)
        L4_2 = L7_1.parse_info
        L5_2 = L3_2
        L6_2 = A2_2
        return L4_2(L5_2, L6_2)
      end
      L4_2 = nil
      return L4_2
    end
  end
  L3_2 = nil
  return L3_2
end

L7_1.process_squad_reponse = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = type
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 ~= "string" or A0_2 ~= "canceled" then
    L3_2 = nil
    L4_2 = type
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "nil" then
      L4_2 = TRSTR
      L3_2 = L4_2.unknown
    else
      L4_2 = type
      L5_2 = A0_2
      L4_2 = L4_2(L5_2)
      if L4_2 == "string" then
        L3_2 = A0_2
      else
        L4_2 = A0_2.system
        if L4_2 then
          L4_2 = A0_2.system
          L4_2 = L4_2.errors
          if L4_2 then
            L4_2 = A0_2.system
            L4_2 = L4_2.errors
            L4_2 = L4_2[1]
            if L4_2 then
              L4_2 = nil
              L5_2 = A0_2.system
              L5_2 = L5_2.errors
              L5_2 = L5_2[1]
              L5_2 = L5_2.message_code
              if L5_2 then
                L5_2 = tostring
                L6_2 = A0_2.system
                L6_2 = L6_2.errors
                L6_2 = L6_2[1]
                L6_2 = L6_2.message_code
                L5_2 = L5_2(L6_2)
                L4_2 = L5_2 or L4_2
                if not L5_2 then
                  L4_2 = ""
                end
                L5_2 = TRSTR
                L6_2 = "server.error."
                L7_2 = L4_2
                L6_2 = L6_2 .. L7_2
                L3_2 = L5_2[L6_2]
              else
                L5_2 = tostring
                L6_2 = A0_2.system
                L6_2 = L6_2.errors
                L6_2 = L6_2[1]
                L6_2 = L6_2.code
                L5_2 = L5_2(L6_2)
                L4_2 = L5_2 or L4_2
                if not L5_2 then
                  L4_2 = ""
                end
                L5_2 = TRSTR
                L6_2 = "server.error."
                L7_2 = L4_2
                L6_2 = L6_2 .. L7_2
                L3_2 = L5_2[L6_2]
              end
              L2_2 = L4_2 == "squad_no_squad_msg"
          end
        end
        else
          L4_2 = A0_2.error
          if L4_2 then
            L4_2 = type
            L5_2 = A0_2.error
            L4_2 = L4_2(L5_2)
            if L4_2 == "string" then
              L4_2 = A0_2.error
              if L4_2 == "network" then
                L4_2 = TRSTR
                L3_2 = L4_2.failed_commit_format
            end
            else
              L4_2 = A0_2.code
              if L4_2 then
                L4_2 = A0_2.code
                if L4_2 == "throw" then
                  L4_2 = A0_2.text
                  if L4_2 then
                    L3_2 = A0_2.text
                end
              end
              else
                L4_2 = L0_1.tostring
                L5_2 = A0_2
                L4_2 = L4_2(L5_2)
                L3_2 = L4_2
              end
            end
          else
            L4_2 = A0_2.is_server_err
            if L4_2 then
              L4_2 = TRSTR
              L3_2 = L4_2["server.error.is_server_err"]
            else
              L4_2 = L0_1.tostring
              L5_2 = A0_2
              L4_2 = L4_2(L5_2)
              L3_2 = L4_2
            end
          end
        end
      end
    end
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = assert
    L8_2 = A1_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2[L7_2]
    L5_2.error = L3_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "error_msg"
    L7_2 = A1_2
    L8_2 = L4_2
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L4_2
    L6_2 = L2_2
    return L5_2, L6_2
  else
    L3_2 = TRSTR
    L3_2 = L3_2["guild.canceled"]
    return L3_2
  end
end

L7_1.format_error_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.format_error_message
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L4_2 then
    A0_2._cached_random_guilds_for_join = nil
  end
  return L3_2
end

L7_1.handle_join_error = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L8_1
  L4_2 = "accept_invite_request"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._ctx
  L3_2 = {}
  L3_2.cmd = "squad_accept_invite"
  L4_2 = {}
  L5_2 = {}
  L6_2 = A1_2.uid
  L5_2[1] = L6_2
  L4_2.uids = L5_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2.at = L4_2
  L3_2.report_error = false
  L5_2 = L2_2
  L4_2 = L2_2.exec_server_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = L8_1
  L8_2 = "accept_invite_request"
  L9_2 = L4_2
  L10_2 = L0_1.tostringf
  L11_2 = L5_2
  L10_2, L11_2 = L10_2(L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L7_1.process_squad_reponse
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = A0_2.id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1.add_has_data
  L8_2 = L6_2
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_guild_info
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L7_1.accept_invite_request = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L8_1
  L4_2 = "reject_invite_request"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._ctx
  L3_2 = {}
  L3_2.cmd = "squad_reject_invite"
  L4_2 = {}
  L5_2 = {}
  L6_2 = A1_2.uid
  L5_2[1] = L6_2
  L4_2.uids = L5_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2.at = L4_2
  L3_2.report_error = false
  L5_2 = L2_2
  L4_2 = L2_2.exec_server_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = L8_1
  L8_2 = "reject_invite_request"
  L9_2 = L4_2
  L10_2 = L0_1.tostringf
  L11_2 = L5_2
  L10_2, L11_2 = L10_2(L11_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L7_1.process_squad_reponse
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = A0_2.id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1.add_has_data
  L8_2 = L6_2
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_guild_info
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L7_1.reject_invite_request = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L8_1
  L4_2 = "kick_user"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._ctx
  L3_2 = L6_1.squad_kick
  L4_2 = {}
  L4_2.uid = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.exec_sync_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L7_1.process_squad_reponse
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = A0_2.id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1.add_has_data
  L8_2 = L6_2
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_guild_info
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  if L4_2 then
    L8_2 = A0_2
    L7_2 = A0_2.delete_member
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L7_1.kick_user = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.system
  if L1_2 then
    L1_2 = A0_2.system
    L1_2 = L1_2.errors
    if L1_2 then
      L1_2 = A0_2.system
      L1_2 = L1_2.errors
      L1_2 = L1_2[1]
      if L1_2 then
        L1_2 = log
        L1_2 = L1_2.error
        L2_2 = L8_1
        L3_2 = "server error:"
        L4_2 = L0_1.tostring
        L5_2 = A0_2.system
        L5_2 = L5_2.errors
        L5_2 = L5_2[1]
        L4_2, L5_2 = L4_2(L5_2)
        L1_2(L2_2, L3_2, L4_2, L5_2)
        L1_2 = false
        return L1_2
      end
    end
  end
  L1_2 = true
  return L1_2
end

L7_1.check_server_command_status = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._ctx
  L2_2 = L6_1.squad_leave
  L3_2 = {}
  L2_2 = L2_2(L3_2)
  A0_2._skip_update = true
  L4_2 = L1_2
  L3_2 = L1_2.exec_sync_command
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  A0_2._skip_update = nil
  if L3_2 and L4_2 then
    L5_2 = L7_1.check_server_command_status
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A0_2._ctx
      L6_2 = L5_2
      L5_2 = L5_2.get_user_profile_data
      L7_2 = "last_chat_messages"
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L5_2 = {}
      end
      L5_2.guild = nil
      A0_2._cached_random_guilds_for_join = nil
      L7_2 = A0_2
      L6_2 = A0_2.load_state
      L8_2 = nil
      L6_2(L7_2, L8_2)
  end
  else
    L5_2 = false
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = L8_1
  L7_2 = "squad_leave"
  L8_2 = L3_2
  L9_2 = L0_1.tostringf
  L10_2 = L4_2
  L9_2, L10_2 = L9_2(L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L7_1.exec_leave = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._ctx
  L2_2 = {}
  L2_2.cmd = "squad_cancel_join_request"
  L3_2 = {}
  L4_2 = A0_2.id
  L3_2.squad_id = L4_2
  L2_2.params = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.exec_server_command
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 and L4_2 then
    L5_2 = L7_1.check_server_command_status
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = L8_1
      L7_2 = "cancel_join_request"
      L8_2 = L3_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L3_2
      L6_2 = L4_2
      return L5_2, L6_2
  end
  else
    L5_2 = false
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

L7_1.cancel_join_request = L10_1
L10_1 = {}
L11_1 = "name"
L12_1 = "description"
L13_1 = "type"
L14_1 = "min_fame"
L15_1 = "total_fame"
L16_1 = "region"
L17_1 = "badge"
L18_1 = "members_count"
L19_1 = "guild_chest_souls"
L20_1 = "guild_chest_action_id"
L21_1 = "created_at"
L22_1 = "current_challenge"
L23_1 = "guild_boss_souls"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1
L10_1[6] = L16_1
L10_1[7] = L17_1
L10_1[8] = L18_1
L10_1[9] = L19_1
L10_1[10] = L20_1
L10_1[11] = L21_1
L10_1[12] = L22_1
L10_1[13] = L23_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.uid
    L7_2.uid = L8_2
    L8_2 = L6_2.name
    L7_2.name = L8_2
    L8_2 = L6_2.avatar
    L7_2.icon = L8_2
    L8_2 = L6_2.level
    L7_2.level = L8_2
    L8_2 = L6_2.fame
    L7_2.fame = L8_2
    L8_2 = L6_2.type
    L7_2.role = L8_2
    L8_2 = L6_2.squad_units_donated_weekly
    L7_2.squad_units_donated_weekly = L8_2
    L8_2 = L6_2.guild_donate_rating
    L7_2.guild_donate_rating = L8_2
    L8_2 = L6_2.vip_level
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.vip_level = L8_2
    L8_2 = L6_2.updated_at
    L7_2.role_updated_at = L8_2
    L8_2 = L6_2.guild_chest_souls
    L7_2.guild_chest_souls = L8_2
    L8_2 = L6_2.guild_chest_action_active
    L7_2.guild_chest_action_active = L8_2
    L8_2 = L6_2.guild_activity_points
    L7_2.guild_activity_points = L8_2
    L8_2 = L6_2.last_activity
    L7_2.last_activity = L8_2
    L8_2 = L6_2.created_at
    L7_2.guild_joined_at = L8_2
    L8_2 = L6_2.guild_boss_souls
    L7_2.guild_boss_souls = L8_2
    L8_2 = L6_2.guild_boss_action_active
    L7_2.guild_boss_action_active = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L12_1 = {}
L13_1 = {}
L13_1.guild_donate_rating = 0
L12_1.main = L13_1
L13_1 = {}
L13_1.guild_activity_points = 0
L12_1.activity = L13_1
L13_1 = {}
L13_1.guild_chest_souls = 0
L13_1.guild_chest_action_active = false
L12_1.souls = L13_1
L13_1 = {}
L13_1.guild_boss_souls = 0
L13_1.guild_boss_action_active = false
L12_1.boss_souls = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    return
  end
  L2_2 = nil
  L3_2 = nil
  L4_2 = A0_2._ctx
  L4_2 = L4_2.user_id
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.uid
    if L10_2 == L4_2 then
      L2_2 = L8_2
      L3_2 = L9_2
      break
    end
  end
  if not L2_2 then
    return
  end
  L5_2 = {}
  L6_2 = {}
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2._ctx
    L0_3 = L0_3.user_name
    return L0_3
  end
  
  L6_2.name = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2._ctx
    L0_3 = L0_3.avatar
    return L0_3
  end
  
  L6_2.icon = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2._ctx
    L0_3 = L0_3.model
    L0_3 = L0_3.user
    L0_3 = L0_3.team
    L0_3 = L0_3.level
    return L0_3
  end
  
  L6_2.level = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2._ctx
    L0_3 = L0_3.model
    L0_3 = L0_3.user
    L0_3 = L0_3.pvp_arena
    L0_3 = L0_3.rating
    return L0_3
  end
  
  L6_2.fame = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2.info
    if L0_3 then
      L0_3 = A0_2.info
      L0_3 = L0_3.role
    end
    return L0_3
  end
  
  L6_2.role = L7_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2._ctx
    L0_3 = L0_3.model
    L0_3 = L0_3.user
    L1_3 = L0_3
    L0_3 = L0_3.get_vip_level
    return L0_3(L1_3)
  end
  
  L6_2.vip_level = L7_2
  L5_2._support_properties = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L5_2._support_properties
    L11_2 = L11_2[L9_2]
    if not L11_2 then
      L5_2[L9_2] = L10_2
    end
  end
  L6_2 = setmetatable
  L7_2 = L5_2
  L8_2 = {}
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._support_properties
    L2_3 = L2_3[A1_3]
    if L2_3 then
      L3_3 = L2_3
      L4_3 = ctx
      return L3_3(L4_3)
    end
  end
  
  L8_2.__index = L9_2
  L6_2(L7_2, L8_2)
  A1_2[L2_2] = L5_2
  L6_2 = true
  return L6_2
end

L7_1.patch_myself = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A0_2 or L7_2
  if not A0_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1.challenges
    L11_2 = L11_2.by_id
    L12_2 = L10_2.challenge_id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2 or L12_2
    if L11_2 then
      L12_2 = L11_2.season_id
    end
    if L12_2 then
      L13_2 = L10_2.place
      if L13_2 <= 3 then
        L13_2 = L5_2[L12_2]
        if L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2[L12_2]
          L15_2 = L10_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = {}
          L14_2 = L10_2
          L13_2[1] = L14_2
          L5_2[L12_2] = L13_2
        end
      end
    end
  end
  L6_2 = pairs
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1.guild_boss
    L11_2 = L11_2.by_id
    L12_2 = L10_2.challenge_id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2 or L12_2
    if L11_2 then
      L12_2 = L11_2.season_id
    end
    if L12_2 then
      L13_2 = L10_2.place
      if L13_2 <= 3 then
        L13_2 = L5_2[L12_2]
        if L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2[L12_2]
          L15_2 = L10_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = {}
          L14_2 = L10_2
          L13_2[1] = L14_2
          L5_2[L12_2] = L13_2
        end
      end
    end
  end
  L6_2 = pairs
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1.clanwar_seasons
    L11_2 = L11_2.by_id
    L12_2 = L10_2.challenge_id
    L11_2 = L11_2[L12_2]
    if L11_2 then
      L12_2 = L11_2.season_id
      if L12_2 then
        goto lbl_84
      end
    end
    L12_2 = 6
    ::lbl_84::
    if L12_2 then
      L13_2 = L10_2.place
      if L13_2 <= 3 then
        L13_2 = L5_2[L12_2]
        if L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2[L12_2]
          L15_2 = L10_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = {}
          L14_2 = L10_2
          L13_2[1] = L14_2
          L5_2[L12_2] = L13_2
        end
      end
    end
  end
  L6_2 = pairs
  L7_2 = A3_2 or L7_2
  if not A3_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_1.festive_event
    L11_2 = L11_2.by_id
    L12_2 = L10_2.challenge_id
    if not L12_2 then
      L12_2 = 1
    end
    L11_2 = L11_2[L12_2]
    if L11_2 then
      L12_2 = L11_2.season_id
      if L12_2 then
        goto lbl_123
      end
    end
    L12_2 = 6
    ::lbl_123::
    if L12_2 then
      L13_2 = L10_2.place
      if L13_2 <= 3 then
        L13_2 = L5_2[L12_2]
        if L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2[L12_2]
          L15_2 = L10_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = {}
          L14_2 = L10_2
          L13_2[1] = L14_2
          L5_2[L12_2] = L13_2
        end
      end
    end
  end
  L6_2 = pairs
  L7_2 = A4_2 or L7_2
  if not A4_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.global_season_id
    if L11_2 then
      L12_2 = L2_1.challenge_seasons
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L11_2]
      if L12_2 then
        L12_2 = L10_2.place
        if L12_2 <= 3 then
          L12_2 = L5_2[L11_2]
          if not L12_2 then
            L12_2 = {}
          end
          L5_2[L11_2] = L12_2
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L5_2[L11_2]
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  L6_2 = {}
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = {}
    L14_2.season_id = L10_2
    L14_2.cups = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.season_id
    L3_3 = A1_3.season_id
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  return L6_2
end

L7_1.sort_challenges_by_season = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = A0_2.id
  end
  L2_2.id = L3_2
  L3_2 = ipairs
  L4_2 = L10_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2[L7_2]
    L2_2[L7_2] = L8_2
  end
  L3_2 = A0_2.world
  L2_2.world = L3_2
  L3_2 = A0_2.badge
  if L3_2 then
    L4_2 = type
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "table" then
      L4_2 = L3_2.bg
      if L4_2 then
        goto lbl_32
      end
      L4_2 = L3_2.fg
      if L4_2 then
        goto lbl_32
      end
    end
  end
  L4_2 = _G
  L3_2 = L4_2.default_guild_badge
  ::lbl_32::
  L2_2.badge = L3_2
  L4_2 = {}
  L5_2 = A0_2.members
  if L5_2 then
    L5_2 = L11_1
    L6_2 = L4_2
    L7_2 = A0_2.members
    L5_2(L6_2, L7_2)
  end
  L2_2.members = L4_2
  L5_2 = L9_1
  L6_2 = A0_2.challenges_cups
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2.challenges_cups
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L7_1.sort_challenges_by_season
      L6_2 = A0_2.challenges_cups
      L7_2 = nil
      L8_2 = nil
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2.challenges_cups = L5_2
    end
  end
  L5_2 = L9_1
  L6_2 = A0_2.boss_cups
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2.boss_cups
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L7_1.sort_challenges_by_season
      L6_2 = nil
      L7_2 = A0_2.boss_cups
      L8_2 = nil
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2.boss_cups = L5_2
    end
  end
  L5_2 = L9_1
  L6_2 = A0_2.clanwar_cups
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2.clanwar_cups
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L7_1.sort_challenges_by_season
      L6_2 = nil
      L7_2 = nil
      L8_2 = A0_2.clanwar_cups
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2.clanwar_cups = L5_2
    end
  end
  L5_2 = L9_1
  L6_2 = A0_2.festive_cups
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2.festive_cups
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L7_1.sort_challenges_by_season
      L6_2 = nil
      L7_2 = nil
      L8_2 = nil
      L9_2 = A0_2.festive_cups
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L2_2.festive_cups = L5_2
    end
  end
  L5_2 = L9_1
  L6_2 = A0_2.demon_cups
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = next
    L6_2 = A0_2.demon_cups
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L7_1.sort_challenges_by_season
      L6_2 = nil
      L7_2 = nil
      L8_2 = nil
      L9_2 = nil
      L10_2 = A0_2.demon_cups
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L2_2.depths_chaos_event_cups = L5_2
    end
  end
  return L2_2
end

L7_1.parse_info = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.id
  if L2_2 then
    L2_2 = A0_2.room
    if not L2_2 then
      L2_2 = A0_2
      L3_2 = {}
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_public_message
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_public_message = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_connection_lost
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_connection_lost = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_connection_lost
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_connection_retry = L4_2
      
      function L4_2(A0_3, A1_3)
      end
      
      L3_2.on_connectionResume = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_global_message_to_room
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_global_message_to_room = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_global_squad_updated
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_global_squad_updated = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_current_history
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_current_history = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_room_variable_duels_changed
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_room_variable_duels_changed = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_room_variable_guild_chest_souls_changed
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_room_variable_guild_chest_souls_changed = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_private_message
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_private_message = L4_2
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3._room_on_room_variable_guild_boss_souls_changed
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      
      L3_2.on_room_variable_guild_boss_souls_changed = L4_2
      L4_2 = A0_2._ctx
      L4_2 = L4_2.smartfox
      L5_2 = L4_2
      L4_2 = L4_2.open_room
      L6_2 = A1_2
      L7_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      A0_2.room = L4_2
    end
  end
end

L7_1.chat_init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L8_1
  L3_2 = "chat_release"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.msg_delegate
  if L1_2 then
    L1_2 = A0_2.msg_delegate
    L1_2 = L1_2.on_chat_released
    if L1_2 then
      L1_2 = A0_2.msg_delegate
      L2_2 = L1_2
      L1_2 = L1_2.on_chat_released
      L1_2(L2_2)
    end
  end
  L1_2 = A0_2.guild_delegate
  if L1_2 then
    L1_2 = A0_2.guild_delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_kicked
    L1_2(L2_2)
  end
  L1_2 = A0_2.room
  if L1_2 then
    L1_2 = A0_2.room
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.room = nil
  end
end

L7_1.chat_release = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.room
  if L2_2 then
    A0_2.msg_delegate = A1_2
    L2_2 = {}
    L3_2 = A0_2.room
    L2_2._room = L3_2
    L2_2.guild = A0_2
    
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
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_3.guild
        L2_3 = L1_3
        L1_3 = L1_3.is_joined
        L1_3 = L1_3(L2_3)
        if L1_3 then
          L1_3 = A0_3.guild
          L1_3 = L1_3.self_guild_info
          if L1_3 then
            L1_3 = A0_3.guild
            L2_3 = L1_3
            L1_3 = L1_3.waiting_guild_info
            L1_3 = L1_3(L2_3)
            L1_3 = not L1_3
          end
        end
      end
      return L1_3
    end
    
    L2_2.is_joined = L3_2
    
    function L3_2(A0_3)
      local L1_3
      L1_3 = A0_3.guild
      L1_3 = L1_3.self_guild_info
      if not L1_3 then
        L1_3 = {}
        return L1_3
      end
      L1_3 = A0_3.guild
      L1_3 = L1_3.chat_history
      return L1_3
    end
    
    L2_2.get_history = L3_2
    
    function L3_2(A0_3, ...)
      local L1_3, L2_3, L3_3
      L1_3 = A0_3.guild
      L1_3.msg_delegate = nil
      L1_3 = log
      L1_3 = L1_3.debug
      L2_3 = L8_1
      L3_3 = "close room wrapper"
      L1_3(L2_3, L3_3)
    end
    
    L2_2.close = L3_2
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L7_1.get_room = L13_1

function L13_1(A0_2, A1_2)
  A0_2.guild_delegate = A1_2
end

L7_1.set_guild_delegate = L13_1

function L13_1(A0_2)
  local L1_2
  A0_2.guild_delegate = nil
end

L7_1.remove_guild_delegate = L13_1

function L13_1(A0_2, A1_2)
  A0_2.event_delegate = A1_2
end

L7_1.set_event_delegate = L13_1

function L13_1(A0_2)
  local L1_2
  A0_2.event_delegate = nil
end

L7_1.remove_event_delegate = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_item_transfer_message
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A1_2.data
    L2_2 = L2_2.message_params
    L2_2 = L2_2.receiver_uid
    L3_2 = A0_2._ctx
    L3_2 = L3_2.instance
    L3_2 = L3_2.user_id
    L2_2 = L2_2 == L3_2
  end
  return L2_2
end

L7_1.is_item_receive_message = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.sender
  L2_2 = L2_2.uid
  L2_2 = L2_2 == "-1"
  return L2_2
end

L7_1.is_item_transfer_message = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.message
  L2_2 = L2_2 == "red_envelope_share"
  return L2_2
end

L7_1.is_red_envelope_message = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.sender
  L2_2 = L2_2.uid
  L2_2 = L2_2 == "-1"
  return L2_2
end

L7_1.is_guild_raid_message = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.instance
  if not L3_2 then
    return
  end
  if A1_2 then
    L3_2 = A1_2.data
    if L3_2 then
      L3_2 = A1_2.data
      L3_2 = L3_2.sent_at
      if L3_2 then
        L3_2 = require
        L4_2 = "window.guild.chat.guild_chat_controller"
        L3_2 = L3_2(L4_2)
        L4_2 = A1_2.sender
        L4_2 = L4_2.uid
        if L4_2 == "-1" then
          L4_2 = A1_2.message
          if L4_2 == "item_transfer" then
            L4_2 = L3_2.get_last_visible_message
            L5_2 = A0_2.chat_history
            L4_2 = L4_2(L5_2)
            A0_2._last_received_message_time = L4_2
            return
          end
        end
        L4_2 = A1_2.data
        L4_2 = L4_2.sent_at
        L5_2 = A0_2._last_received_message_time
        if L4_2 > L5_2 then
          L4_2 = L3_2.is_message_visible
          L5_2 = A0_2.chat_history
          L4_2 = L4_2(L5_2)
          if not L4_2 then
            return
          end
          L4_2 = A1_2.data
          L4_2 = L4_2.sent_at
          A0_2._last_received_message_time = L4_2
        end
      end
    end
  end
end

L7_1.update_last_message_received_time = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1.copy
  L3_2 = A1_2.sender
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_user_role
  L5_2 = L2_2.uid
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.role = L3_2
  L3_2 = {}
  L4_2 = A1_2.message
  L3_2.message = L4_2
  L3_2.sender = L2_2
  L4_2 = A1_2.data
  L3_2.data = L4_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.chat_history
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_last_message_received_time
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.msg_delegate
  if L4_2 then
    L4_2 = A0_2.msg_delegate
    L5_2 = L4_2
    L4_2 = L4_2.on_public_message
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L7_1._room_on_public_message = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.msg_delegate
  if L2_2 then
    L2_2 = A0_2.msg_delegate
    L2_2 = L2_2.on_connection_lost
    if L2_2 then
      L2_2 = A0_2.msg_delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_connection_lost
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.self_guild_info
  if L2_2 then
    A0_2._need_update_guild_info_on_join = true
  end
end

L7_1._room_on_connection_lost = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "guild:_room_on_private_message"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.msg_delegate
  if L2_2 then
    L2_2 = A0_2.msg_delegate
    L2_2 = L2_2.on_private_message
    if L2_2 then
      L2_2 = L0_1.copy
      L3_2 = A1_2.sender
      L2_2 = L2_2(L3_2)
      L4_2 = A0_2
      L3_2 = A0_2.get_user_role
      L5_2 = L2_2.uid
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.role = L3_2
      L3_2 = {}
      L4_2 = A1_2.message
      L3_2.message = L4_2
      L3_2.sender = L2_2
      L4_2 = A1_2.data
      L3_2.data = L4_2
      L4_2 = A0_2._ctx
      L4_2 = L4_2.duel_controller
      L5_2 = L4_2
      L4_2 = L4_2.on_private_message
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
  end
  else
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = L8_1
    L4_2 = "no on_private_message"
    L2_2(L3_2, L4_2)
  end
end

L7_1._room_on_private_message = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = nil
  L2_2 = {}
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.get_user_profile_data
  L5_2 = "last_chat_messages"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L3_2 = L3_2.item_received
  L4_2 = ipairs
  L5_2 = A0_2.chat_history
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.is_item_receive_message
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      if L3_2 then
        L9_2 = L8_2.data
        L9_2 = L9_2.sent_at
        if not (L3_2 < L9_2) then
          goto lbl_44
        end
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      if L1_2 then
        L9_2 = L8_2.data
        L9_2 = L9_2.sent_at
        if L1_2 < L9_2 then
          L9_2 = L8_2.data
          L9_2 = L9_2.sent_at
          L1_2 = L9_2 or L1_2
          if not L9_2 then
          end
        end
      else
        L9_2 = L8_2.data
        L1_2 = L9_2.sent_at
      end
    end
    ::lbl_44::
  end
  if L1_2 then
    L2_2.last_item_recived_time = L1_2
    return L2_2
  end
  L4_2 = nil
  return L4_2
end

L7_1.get_unshown_item_transfers = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.instance
  if not L3_2 then
    return
  end
  L3_2 = A0_2.room
  if L3_2 then
    L3_2 = L0_1.copy
    L4_2 = A0_2.room
    L5_2 = L4_2
    L4_2 = L4_2.get_history
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    A0_2.chat_history = L3_2
    L3_2 = ipairs
    L4_2 = A0_2.chat_history
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.sender
      L10_2 = A0_2
      L9_2 = A0_2.get_user_role
      L11_2 = L7_2.sender
      L11_2 = L11_2.uid
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.role = L9_2
    end
    L3_2 = require
    L4_2 = "window.guild.chat.guild_chat_controller"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.get_last_visible_message
    L5_2 = A0_2.chat_history
    L4_2 = L4_2(L5_2)
    A0_2._last_received_message_time = L4_2
    L4_2 = A0_2.room
    L5_2 = L4_2
    L4_2 = L4_2.get_variable
    L6_2 = "duels"
    L4_2 = L4_2(L5_2, L6_2)
    A0_2._active_duels = L4_2
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = L8_1
    L6_2 = "_room_on_current_history duels:"
    L7_2 = L0_1.tostringf
    L8_2 = A0_2._active_duels
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_unshown_item_transfers
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L4_2.last_item_recived_time
      A0_2.last_item_recived_time = L5_2
      L5_2 = A0_2.receive_items_listener
      if L5_2 then
        L5_2 = A0_2.receive_items_listener
        L6_2 = L5_2
        L5_2 = L5_2.on_changed
        L7_2 = "item_received"
        L8_2 = L4_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
    L5_2 = A0_2._need_update_guild_info_on_join
    if L5_2 then
      A0_2._need_update_guild_info_on_join = nil
      L6_2 = A0_2
      L5_2 = A0_2.update_guild_cache
      L5_2(L6_2)
    end
  end
  L3_2 = A0_2.msg_delegate
  if L3_2 then
    L3_2 = A0_2.self_guild_info
    if L3_2 then
      L3_2 = A0_2.msg_delegate
      L4_2 = L3_2
      L3_2 = L3_2.on_current_history
      L5_2 = A0_2.chat_history
      L3_2(L4_2, L5_2)
    end
  end
end

L7_1._room_on_current_history = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "_room_on_global_message_to_room"
  L2_2(L3_2, L4_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2.params
  L3_2 = L3_2.data
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.timestamp
  if not L3_2 then
    L3_2 = os
    L3_2 = L3_2.time
    L3_2 = L3_2()
  end
  L2_2.sent_at = L3_2
  L3_2 = {}
  L4_2 = A1_2.params
  L4_2 = L4_2.message
  L3_2.message = L4_2
  L4_2 = A1_2.params
  L4_2 = L4_2.sender
  L3_2.sender = L4_2
  L3_2.data = L2_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.room
  L5_2 = L5_2._history
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2._room_on_public_message
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_item_receive_message
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = L8_1
    L6_2 = "received items, sync with server"
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.force_commit
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = L2_2.sent_at
    A0_2.last_item_recived_time = L4_2
    L4_2 = {}
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L4_2
    L7_2 = A1_2.params
    L5_2(L6_2, L7_2)
    L5_2 = L2_2.sent_at
    L4_2.last_item_recived_time = L5_2
    L5_2 = A0_2.receive_items_listener
    if L5_2 then
      L5_2 = A0_2.receive_items_listener
      L6_2 = L5_2
      L5_2 = L5_2.on_changed
      L7_2 = "item_received"
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_item_transfer_message
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = L8_1
    L6_2 = "item_transfer_message:"
    L7_2 = L0_1.tostringf
    L8_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L1_1.soul_stone_donate_points
    L5_2 = L2_2.message_params
    L5_2 = L5_2.count
    L4_2 = L4_2 * L5_2
    L6_2 = A0_2
    L5_2 = A0_2.update_self_guild_donation
    L7_2 = L2_2.message_params
    L7_2 = L7_2.sender_uid
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_red_envelope_message
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = L8_1
    L6_2 = "red_envelope_message:"
    L7_2 = L0_1.tostringf
    L8_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = A0_2.self_guild_info
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.notify_self_info_changed
      L6_2 = A0_2.self_guild_info
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_guild_raid_message
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = L8_1
    L6_2 = "raid_message:"
    L7_2 = L0_1.tostringf
    L8_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = A0_2.receive_items_listener
    if L4_2 then
      L4_2 = A0_2.receive_items_listener
      L5_2 = L4_2
      L4_2 = L4_2.on_changed
      L6_2 = "raid_message"
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L7_1._room_on_global_message_to_room = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.self_guild_info
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A0_2.self_guild_info
  L4_2 = L4_2.members
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.uid
    if L8_2 == A1_2 then
      L8_2 = L7_2.guild_donate_rating
      if not L8_2 then
        L8_2 = 0
      end
      L8_2 = L8_2 + A2_2
      L7_2.guild_donate_rating = L8_2
      L9_2 = A0_2
      L8_2 = A0_2.notify_self_info_changed
      L10_2 = A0_2.self_guild_info
      L8_2(L9_2, L10_2)
      return
    end
  end
end

L7_1.update_self_guild_donation = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.id
    if L2_2 then
      L2_2 = A0_2.id
      L3_2 = A1_2.id
      if L2_2 == L3_2 then
        L2_2 = log
        L2_2 = L2_2.debug
        L3_2 = L8_1
        L4_2 = "update self_guild_info"
        L2_2(L3_2, L4_2)
        A0_2.self_guild_info = A1_2
        L3_2 = A0_2
        L2_2 = A0_2.patch_myself
        L4_2 = A0_2.self_guild_info
        L4_2 = L4_2.members
        L2_2(L3_2, L4_2)
        L2_2 = A0_2.msg_delegate
        if L2_2 then
          L2_2 = A0_2.msg_delegate
          L3_2 = L2_2
          L2_2 = L2_2.on_current_history
          L2_2(L3_2)
        end
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.update_self_guild
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.notify_self_info_changed
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.update_guild_info = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.guild_delegate
  if L2_2 then
    L2_2 = L0_1.copy
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.model
    L2_2.model = L3_2
    L3_2 = A0_2.guild_delegate
    L4_2 = L3_2
    L3_2 = L3_2.on_squad_updated
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L7_1.notify_self_info_changed = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.id
  if not L2_2 then
    return
  end
  L2_2 = A0_2._update_guild_info_wait
  if L2_2 then
    L2_2 = A0_2._update_guild_info_wait
    if L2_2 == "start" then
      return
    end
  end
  while true do
    L2_2 = A0_2._get_guild_info_wait
    if not L2_2 then
      break
    end
    A0_2._update_guild_info_wait = "start"
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2()
  end
  L2_2 = A0_2.id
  if not L2_2 then
    A0_2._update_guild_info_wait = nil
    return
  end
  A0_2._update_guild_info_wait = "progress"
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "update_guild_status"
  L2_2(L3_2, L4_2)
  L2_2 = L7_1.load_data
  L3_2 = A0_2.id
  L4_2 = {}
  L4_2.force_add_squad = 1
  L4_2.need_squad_world = 1
  L5_2 = {}
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = "main"
  end
  L5_2.type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_guild_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2._update_guild_info_wait = nil
end

L7_1.update_guild_status = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = L8_1
    L2_3 = "update_guild_cache"
    L3_3 = L0_1.tostring
    L4_3 = fields
    L3_3, L4_3 = L3_3(L4_3)
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_guild_status
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L7_1.update_guild_cache = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._update_guild_info_wait
  return L1_2
end

L7_1.waiting_guild_info_update = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.id
  if L2_2 then
    L2_2 = A0_2._skip_update
    if not L2_2 then
      L2_2 = application
      L2_2 = L2_2.thread
      L3_2 = L2_2
      L2_2 = L2_2.AddThread
      
      function L4_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = log
        L0_3 = L0_3.info
        L1_3 = L8_1
        L2_3 = "_room_on_global_squad_updated"
        L3_3 = A0_2.world_id
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = A1_2.params
        L0_3 = L0_3.world_changed
        if L0_3 then
          L0_3 = log
          L0_3 = L0_3.info
          L1_3 = L8_1
          L2_3 = "world changed: "
          L3_3 = A1_2.params
          L3_3 = L3_3.world_changed
          L3_3 = L3_3.from
          L4_3 = A1_2.params
          L4_3 = L4_3.world_changed
          L4_3 = L4_3.to
          L5_3 = "crnt:"
          L6_3 = A0_2.world_id
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
          L0_3 = A1_2.params
          L0_3 = L0_3.world_changed
          L0_3 = L0_3.from
          L1_3 = A0_2.world_id
          if L0_3 == L1_3 then
            L0_3 = A1_2.params
            L0_3 = L0_3.world_changed
            L0_3 = L0_3.changes
            if L0_3 then
              L0_3 = A1_2.params
              L0_3 = L0_3.world_changed
              L0_3 = L0_3.changes
              if L0_3 ~= "" then
                L0_3 = A0_2.data_storage
                if L0_3 ~= nil then
                  L0_3 = A0_2.data_storage
                  L1_3 = L0_3
                  L0_3 = L0_3.apply_changes
                  L2_3 = A1_2.params
                  L2_3 = L2_3.world_changed
                  L2_3 = L2_3.changes
                  L0_3(L1_3, L2_3)
                end
              end
            end
            L0_3 = A1_2.params
            L0_3 = L0_3.world_changed
            L0_3 = L0_3.to
            A0_2.world_id = L0_3
            L0_3 = L5_1.current_scene
            L1_3 = L0_3
            L0_3 = L0_3.process_events
            L2_3 = {}
            L2_3.guild_world_changed = true
            L3_3 = A1_2.params
            L3_3 = L3_3.world_changed
            L3_3 = L3_3.changes
            L2_3.changes = L3_3
            L0_3(L1_3, L2_3)
            return
          end
          L0_3 = A1_2.params
          L0_3 = L0_3.world_changed
          L0_3 = L0_3.to
          L1_3 = A0_2.world_id
          if L0_3 == L1_3 then
            return
          end
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_guild_status
        L0_3(L1_3)
      end
      
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L8_1
    L4_2 = "_room_on_global_squad_updated skipped"
    L2_2(L3_2, L4_2)
  end
end

L7_1._room_on_global_squad_updated = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = L8_1
    L2_3 = "on_global_squad_invite_accepted"
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.id
    if L0_3 then
      L0_3 = A1_2.params
      L0_3 = L0_3.squad_id
      if L0_3 then
        L0_3 = A1_2.params
        L0_3 = L0_3.squad_id
        L1_3 = A0_2.id
        if L0_3 == L1_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_guild_status
          L0_3(L1_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L7_1.on_global_squad_invite_accepted = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.id
  if L2_2 then
    L2_2 = A0_2._skip_update
    if not L2_2 then
      L2_2 = A1_2.params
      L2_2 = L2_2.squad_id
      if L2_2 then
        L2_2 = A1_2.params
        L2_2 = L2_2.squad_id
        L3_2 = A0_2.id
        if L2_2 == L3_2 then
          L2_2 = application
          L2_2 = L2_2.thread
          L3_2 = L2_2
          L2_2 = L2_2.AddThread
          
          function L4_2()
            local L0_3, L1_3, L2_3
            L0_3 = log
            L0_3 = L0_3.info
            L1_3 = L8_1
            L2_3 = "on_global_squad_invite_rejected"
            L0_3(L1_3, L2_3)
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.update_guild_status
            L0_3(L1_3)
          end
          
          L2_2(L3_2, L4_2)
      end
    end
  end
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L8_1
    L4_2 = "on_global_squad_invite_rejected skipped"
    L2_2(L3_2, L4_2)
  end
end

L7_1.on_global_squad_invite_rejected = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[guild]"
  L4_2 = "on_global_kicked_from_squad"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.chat_release
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.reset_context
  L2_2(L3_2)
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.force_commit
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L7_1.on_global_kicked_from_squad = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "_room_on_room_variable_duels_changed duels:"
  L5_2 = L0_1.tostringf
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = "server_time"
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._active_duels = A1_2
  L2_2 = ipairs
  L3_2 = A0_2._active_duels
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "[duel]"
    L9_2 = L6_2.battle_room
    L10_2 = L6_2.status
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2.duels_listener
  if L2_2 then
    L2_2 = A0_2.duels_listener
    L3_2 = L2_2
    L2_2 = L2_2.on_changed
    L4_2 = "duel"
    L6_2 = A0_2
    L5_2 = A0_2.get_active_duels
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  else
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[guild]"
    L4_2 = "not duels listener"
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.msg_delegate
  if L2_2 then
    L2_2 = A0_2.msg_delegate
    L2_2 = L2_2.on_duels_changed
    if L2_2 then
      L2_2 = A0_2.msg_delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_duels_changed
      L5_2 = A0_2
      L4_2 = A0_2.get_active_duels
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end

L7_1._room_on_room_variable_duels_changed = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L8_1
  L5_2 = "_room_on_room_variable_guild_chest_souls_changed:"
  L6_2 = L0_1.tostringf
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = "server_time"
  L8_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = nil
  L4_2 = type
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L3_2 = A1_2.value
  end
  if not L3_2 then
    return
  end
  L4_2 = A0_2.self_guild_info
  if L4_2 then
    L4_2 = A0_2.self_guild_info
    L4_2 = L4_2.guild_chest_souls
    if L4_2 then
      L4_2 = A0_2.self_guild_info
      L4_2 = L4_2.guild_chest_souls
      L4_2 = L4_2 ~= L3_2
    end
    if L4_2 then
      L5_2 = A0_2.self_guild_info
      L5_2.guild_chest_souls = L3_2
      L6_2 = A0_2
      L5_2 = A0_2.update_self_guild
      L5_2(L6_2)
      L5_2 = A0_2._ctx
      L5_2 = L5_2.model
      L5_2 = L5_2.actions
      L5_2 = L5_2.guild_chest
      L6_2 = L5_2
      L5_2 = L5_2.is_active_for_me
      L7_2 = L2_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = A0_2.self_guild_info
        L7_2 = L7_2.guild_chest_action_id
        if L7_2 ~= L6_2 then
          L8_2 = A0_2
          L7_2 = A0_2.update_guild_cache
          L7_2(L8_2)
        end
      end
    end
  end
  L4_2 = A0_2.guild_delegate
  if L4_2 then
    L4_2 = A0_2.guild_delegate
    L4_2 = L4_2.on_guild_chest_souls_changed
    if L4_2 then
      L4_2 = A0_2.guild_delegate
      L5_2 = L4_2
      L4_2 = L4_2.on_guild_chest_souls_changed
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2.msg_delegate
  if L4_2 then
    L4_2 = A0_2.msg_delegate
    L4_2 = L4_2.on_guild_chest_souls_changed
    if L4_2 then
      L4_2 = A0_2.msg_delegate
      L5_2 = L4_2
      L4_2 = L4_2.on_guild_chest_souls_changed
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2.event_delegate
  if L4_2 then
    L4_2 = A0_2.event_delegate
    L4_2 = L4_2.on_guild_chest_souls_changed
    if L4_2 then
      L4_2 = A0_2.event_delegate
      L5_2 = L4_2
      L4_2 = L4_2.on_guild_chest_souls_changed
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

L7_1._room_on_room_variable_guild_chest_souls_changed = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.self_guild_info
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2.model
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L0_1.copy
  L2_2 = A0_2.self_guild_info
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.model
  L1_2.model = L2_2
  return L1_2
end

L7_1.get_cached_self_info = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  while true do
    L3_2 = A0_2._get_guild_info_wait
    if not L3_2 then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2()
  end
  L3_2 = false
  L4_2 = A0_2.id
  if L4_2 then
    if A1_2 then
      L4_2 = A0_2.id
      if A1_2 ~= L4_2 then
        goto lbl_32
      end
    end
    L3_2 = true
    L4_2 = A0_2.self_guild_info
    if L4_2 then
      if A2_2 then
        L4_2 = A0_2.self_guild_info
        L4_2 = L4_2.has_data
        L4_2 = L4_2[A2_2]
        if not L4_2 then
          goto lbl_31
        end
      end
      L5_2 = A0_2
      L4_2 = A0_2.get_cached_self_info
      return L4_2(L5_2)
    end
    ::lbl_31::
    A1_2 = A0_2.id
  end
  ::lbl_32::
  L4_2 = nil
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L7_1.load_data
    L1_3 = A1_2
    L2_3 = {}
    L3_3 = L3_2
    if L3_3 then
      L3_3 = 1
      if L3_3 then
        goto lbl_11
      end
    end
    L3_3 = nil
    ::lbl_11::
    L2_3.need_squad_world = L3_3
    L3_3 = {}
    L4_3 = L3_2
    if L4_3 then
      L4_3 = 0
      if L4_3 then
        goto lbl_20
      end
    end
    L4_3 = 1
    ::lbl_20::
    L3_3.need_world = L4_3
    L4_3 = A2_2
    L3_3.type = L4_3
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L4_2 = L0_3
    L0_3 = L3_2
    if L0_3 then
      L0_3 = A1_2
      L1_3 = A0_2.id
      L0_3 = L0_3 == L1_3
    end
    L3_2 = L0_3
    L0_3 = L4_2
    if L0_3 then
      L0_3 = L3_2
      if L0_3 then
        L0_3 = A2_2
        if L0_3 then
          L0_3 = A2_2
          if L0_3 ~= "main" then
            L0_3 = A0_2.self_guild_info
            if L0_3 then
              goto lbl_78
            end
          end
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.patch_myself
        L2_3 = L4_2.members
        L0_3 = L0_3(L1_3, L2_3)
        if not L0_3 then
          L0_3 = log
          L0_3 = L0_3.info
          L1_3 = "[guild]"
          L2_3 = "info is not available"
          L0_3(L1_3, L2_3)
          L0_3 = false
          L3_2 = L0_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.load_state
          L2_3 = nil
          L0_3(L1_3, L2_3)
        else
          L0_3 = L4_2
          A0_2.self_guild_info = L0_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_self_guild
          L0_3(L1_3)
        end
        L0_3 = L0_1.copy
        L1_3 = L4_2
        L0_3 = L0_3(L1_3)
        L4_2 = L0_3
        goto lbl_82
        ::lbl_78::
        L0_3 = L0_1.copy
        L1_3 = L4_2
        L0_3 = L0_3(L1_3)
        L4_2 = L0_3
      end
    end
    ::lbl_82::
    L0_3 = L4_2
    if L0_3 then
      L0_3 = L3_2
      if L0_3 then
        L0_3 = A0_2.model
        L4_2.model = L0_3
      else
        L0_3 = A0_2._cached_random_guilds_for_join
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_cached_random_guild
          L2_3 = L4_2
          L0_3(L1_3, L2_3)
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.create_guild_model
        L2_3 = L4_2.world
        L0_3 = L0_3(L1_3, L2_3)
        L4_2.model = L0_3
      end
    end
    L0_3 = A0_2._get_guild_info_wait
    L1_3 = L0_3
    L0_3 = L0_3.Clear
    L0_3(L1_3)
    A0_2._get_guild_info_wait = nil
  end
  
  L5_2 = L5_2(L6_2)
  A0_2._get_guild_info_wait = L5_2
  while true do
    L5_2 = A0_2._get_guild_info_wait
    if not L5_2 then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
  end
  return L4_2
end

L7_1.get_guild_info = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_guild_info
  L3_2 = A0_2.id
  return L1_2(L2_2, L3_2)
end

L7_1.get_my_guild_info = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.info
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.info
  L1_2 = L1_2.role
  L2_2 = L1_1.guild_member_role
  L2_2 = L2_2.commander
  L2_2 = L1_2 == L2_2
  return L2_2
end

L7_1.allow_accept_invite = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  if L1_2 then
    L1_2 = A0_2.info
    L1_2 = L1_2.role
  end
  return L1_2
end

L7_1.get_my_role = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.info
  if L1_2 then
    L1_2 = A0_2.info
    L1_2 = L1_2.role
    if L1_2 then
      goto lbl_15
    end
  end
  L1_2 = false
  do return L1_2 end
  ::lbl_15::
  L1_2 = A0_2.info
  L1_2 = L1_2.role
  L2_2 = L1_1.guild_member_role
  L2_2 = L2_2.apprentice
  if L1_2 == L2_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L7_1.pending_join_request = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.self_guild_info
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.self_guild_info
    L3_2 = L3_2.members
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.uid
      if L7_2 == A1_2 then
        return L6_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L7_1.get_member = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_member
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.role
    return L3_2
  end
end

L7_1.get_user_role = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.self_guild_info
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.self_guild_info
    L3_2 = L3_2.members
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.uid
      if L7_2 == A1_2 then
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = A0_2.self_guild_info
        L8_2 = L8_2.members
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        L8_2 = A0_2
        L7_2 = A0_2.notify_self_info_changed
        L9_2 = A0_2.self_guild_info
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L7_1.delete_member = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = A0_2.self_guild_info
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.self_guild_info
    L3_2 = L3_2.members
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.role
      L8_2 = L1_1.guild_member_role
      L8_2 = L8_2.apprentice
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L1_2
end

L7_1.get_pending_invites = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.allow_accept_invite
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.self_guild_info
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.self_guild_info
    L2_2 = L2_2.members
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.role
      L7_2 = L1_1.guild_member_role
      L7_2 = L7_2.apprentice
      if L6_2 == L7_2 then
        L6_2 = true
        return L6_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L7_1.has_pending_invites = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.chat_history
    L1_2 = #L1_2
    if L1_2 ~= 0 then
      goto lbl_11
    end
  end
  L1_2 = false
  do return L1_2 end
  ::lbl_11::
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "last_chat_messages"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.guild
  if not L2_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2._last_received_message_time
  L3_2 = L2_2 < L3_2
  return L3_2
end

L7_1.has_new_message = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.item_requests
  L5_2 = L3_2
  L4_2 = L3_2.check_request_allow
  L6_2 = L2_2
  return L4_2(L5_2, L6_2)
end

L7_1.can_request_item = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L3_2 = A0_2
  L2_2 = A0_2.get_cached_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_chest
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_info
  L6_2 = L3_2
  L7_2 = L2_2.guild_chest_souls
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = true
  L9_2 = L2_2.guild_chest_action_id
  if not L9_2 then
    L9_2 = 0
  end
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = L4_2.state
  L6_2 = L1_1.guild_chest_state
  L6_2 = L6_2.ready
  L5_2 = L5_2 == L6_2
  return L5_2
end

L7_1.has_guild_chest = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L3_2 = A0_2
  L2_2 = A0_2.get_cached_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_boss
  L6_2 = L4_2
  L5_2 = L4_2.get_active_action_id
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.guild_boss
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_info
  L8_2 = L3_2
  L9_2 = L2_2.guild_boss_souls
  if not L9_2 then
    L9_2 = 0
  end
  L10_2 = true
  L11_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = L6_2.state
  L8_2 = L1_1.guild_chest_state
  L8_2 = L8_2.ready
  L7_2 = L7_2 == L8_2
  return L7_2
end

L7_1.has_guild_boss_chest = L13_1
L13_1 = {}

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle_id
  if L1_2 then
    L1_2 = A0_2.red_uid
    if L1_2 then
      L1_2 = A0_2.status
    end
  end
  return L1_2
end

L13_1.is_valid = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_valid
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.status
    L2_2 = L1_1.server_battle_state
    L2_2 = L2_2.RED_CONNECTED
    L1_2 = L1_2 == L2_2
  end
  return L1_2
end

L13_1.is_active = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_valid
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.status
    L2_2 = L1_1.server_battle_state
    L2_2 = L2_2.ALL_CONNECTED
    L1_2 = L1_2 == L2_2
  end
  return L1_2
end

L13_1.is_started = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.server_battle_state
  L1_2 = L1_2._tostring
  L2_2 = A0_2.status
  if not L2_2 then
    L2_2 = -1
  end
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = "unknown"
  end
  return L1_2
end

L13_1.status_string = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_valid
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.status
    L2_2 = L1_1.server_battle_state
    L2_2 = L2_2.FAKE_PREPAIRING
    L1_2 = L1_2 == L2_2
  end
  return L1_2
end

L13_1.is_preparing = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._active_duels
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[duels]"
    L3_2 = "nil"
    L1_2(L2_2, L3_2)
    L1_2 = {}
    return L1_2
  end
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2._active_duels
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "[duels]"
    L9_2 = "add"
    L10_2 = L6_2.battle_id
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L0_1.copy
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.red_uid
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_member
      L10_2 = L7_2.red_uid
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.red_user = L8_2
    end
    L8_2 = L7_2.blue_uid
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_member
      L10_2 = L7_2.blue_uid
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.blue_user = L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = setmetatable
    L11_2 = L7_2
    L12_2 = {}
    L13_2 = L13_1
    L12_2.__index = L13_2
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  return L1_2
end

L7_1.get_active_duels = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._active_duels
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = false
  do return L1_2 end
  ::lbl_10::
  L1_2 = ipairs
  L2_2 = A0_2._active_duels
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.status
    L7_2 = L1_1.server_battle_state
    L7_2 = L7_2.RED_CONNECTED
    if L6_2 ~= L7_2 then
      L6_2 = L5_2.status
      L7_2 = L1_1.server_battle_state
      L7_2 = L7_2.CREATED
      if L6_2 ~= L7_2 then
        goto lbl_31
      end
    end
    L6_2 = L5_2.red_uid
    L7_2 = A0_2._ctx
    L7_2 = L7_2.user_id
    if L6_2 ~= L7_2 then
      L6_2 = true
      return L6_2
    end
    ::lbl_31::
  end
  L1_2 = false
  return L1_2
end

L7_1.is_active_duel_request = L14_1
L14_1 = nil

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._cached_random_guilds_for_join
  if not L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_area_unlock
    L3_2 = "guild"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = A0_2.id
      if not L1_2 then
        L1_2 = L14_1
        if not L1_2 then
          L1_2 = true
          L14_1 = L1_2
          L1_2 = application
          L1_2 = L1_2.thread
          L2_2 = L1_2
          L1_2 = L1_2.AddThread
          
          function L3_2()
            local L0_3, L1_3, L2_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.get_random_guilds_for_join
            L2_3 = nil
            L0_3(L1_3, L2_3)
            L0_3 = false
            L14_1 = L0_3
          end
          
          L1_2(L2_2, L3_2)
        end
      end
    end
  end
end

L7_1.preload_random_guilds_for_join = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2._cached_random_guilds_for_join
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = A1_2.id
    if L8_2 == L9_2 then
      L8_2 = L7_2.best_challenges_cup
      if not L8_2 then
        L8_2 = L7_2.challenges_cups
      end
      L9_2 = L8_2 or L9_2
      if not L8_2 then
        L9_2 = {}
      end
      A1_2.best_challenges_cup = L9_2
      L9_2 = L7_2.best_boss_cup
      if not L9_2 then
        L9_2 = L7_2.boss_cups
      end
      L10_2 = L9_2 or L10_2
      if not L9_2 then
        L10_2 = {}
      end
      A1_2.best_boss_cup = L10_2
      L10_2 = L7_2.best_clanwar_cup
      if not L10_2 then
        L10_2 = L7_2.clanwar_cups
      end
      L11_2 = L10_2 or L11_2
      if not L10_2 then
        L11_2 = {}
      end
      A1_2.best_clanwar_cup = L11_2
      L11_2 = L7_2.best_festive_cup
      if not L11_2 then
        L11_2 = L7_2.festive_cup
      end
      L12_2 = L11_2 or L12_2
      if not L11_2 then
        L12_2 = {}
      end
      A1_2.best_festive_cup = L12_2
      L12_2 = L7_2.best_depths_chaos_event_cup
      if not L12_2 then
        L12_2 = L7_2.demon_cups
        if not L12_2 then
          L12_2 = {}
        end
      end
      A1_2.best_depths_chaos_event_cup = L12_2
      L12_2 = A0_2._cached_random_guilds_for_join
      L12_2[L6_2] = A1_2
      L12_2 = A1_2.type
      L13_2 = L1_1.guild_type
      L13_2 = L13_2.close
      if L12_2 == L13_2 then
        L2_2 = L6_2
      end
      break
    end
  end
  if L2_2 then
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = A0_2._cached_random_guilds_for_join
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L7_1.update_cached_random_guild = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._cached_random_guilds_for_join
  if L2_2 then
    L2_2 = A0_2._cached_random_guilds_for_join
    return L2_2
  end
  L2_2 = {}
  L2_2.cmd = "squad_find_to_join"
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.at = L3_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    L5_2 = type
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 == "string" and L4_2 == "canceled" then
      L5_2 = nil
      L6_2 = "canceled"
      return L5_2, L6_2
    end
  end
  if L3_2 then
    L5_2 = L4_2.squad_search_results_random
    if L5_2 then
      L5_2 = L0_1.copy
      L6_2 = L4_2.squad_search_results_random
      L5_2 = L5_2(L6_2)
      A0_2._cached_random_guilds_for_join = L5_2
      L5_2 = L4_2.squad_search_results_random
      return L5_2
  end
  else
    L5_2 = nil
    L6_2 = L7_1.format_error_message
    L7_2 = L4_2
    L8_2 = "guild.error_get_info"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    return L5_2, L6_2, L7_2, L8_2
  end
end

L7_1.get_random_guilds_for_join = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.room
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.room
  L4_2 = L3_2
  L3_2 = L3_2.is_joined
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A2_2.guild_id
  L4_2 = A0_2.id
  if L3_2 ~= L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = A0_2.chat_history
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.data
    if L8_2 then
      L8_2 = L7_2.data
      L8_2 = L8_2.type
      if L8_2 then
        L8_2 = L7_2.data
        L8_2 = L8_2.type
        if L8_2 == "item_request" then
          L8_2 = L7_2.sender
          if L8_2 then
            L8_2 = L7_2.sender
            L8_2 = L8_2.uid
            L9_2 = A0_2._ctx
            L9_2 = L9_2.user_id
            if L8_2 == L9_2 then
              L8_2 = L7_2.data
              L8_2 = L8_2.requested_at
              if L8_2 then
                L8_2 = math
                L8_2 = L8_2.abs
                L9_2 = L7_2.data
                L9_2 = L9_2.requested_at
                L10_2 = A2_2.requested_at
                L9_2 = L9_2 - L10_2
                L8_2 = L8_2(L9_2)
                if not (L8_2 < 10) then
                  goto lbl_66
                end
              end
              L8_2 = L7_2.data
              L8_2 = L8_2.request_id
              if L8_2 == A1_2 then
                L8_2 = log
                L8_2 = L8_2.debug
                L9_2 = "found some request, skip"
                L8_2(L9_2)
                L8_2 = false
                return L8_2
              end
            end
          end
        end
      end
    end
    ::lbl_66::
  end
  L3_2 = true
  return L3_2
end

L7_1.send_ask_item_request = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._get_guild_info_wait
  if L1_2 then
    L1_2 = A0_2._get_guild_info_wait
    L2_2 = L1_2
    L1_2 = L1_2.Update
    L3_2 = dt
    L1_2(L2_2, L3_2)
  end
end

L7_1.process = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.duels_listener = A1_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "set new duels_listener"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.duels_listener
  if L2_2 then
    L2_2 = A0_2._active_duels
    if L2_2 then
      L2_2 = A0_2.duels_listener
      L3_2 = L2_2
      L2_2 = L2_2.on_changed
      L5_2 = A0_2
      L4_2 = A0_2.get_active_duels
      L4_2, L5_2 = L4_2(L5_2)
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L7_1.subscribe_duels = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.duels_listener
  if L2_2 == A1_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = L8_1
    L4_2 = "reset duels_listener"
    L2_2(L3_2, L4_2)
    A0_2.duels_listener = nil
  end
end

L7_1.unsubscribe_duels = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.receive_items_listener = A1_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L8_1
  L4_2 = "set new receive_items_listener"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.subscribe_receive_items = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.receive_items_listener
  if L2_2 == A1_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = L8_1
    L4_2 = "reset receive_items_listener"
    L2_2(L3_2, L4_2)
    A0_2.receive_items_listener = nil
  end
end

L7_1.unsubscribe_receive_items = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.self_guild_info
  if not L1_2 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = A0_2.self_guild_info
  L1_2 = L1_2.members
  return L1_2
end

L7_1.get_members = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._ctx
  L4_2 = nil
  if A2_2 then
    L5_2 = L6_1.squad_join_recommended
    L6_2 = {}
    L7_2 = math
    L7_2 = L7_2.floor
    L9_2 = L3_2
    L8_2 = L3_2.server_time
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L6_2.at = L7_2
    L7_2 = A1_2.mail_id
    L6_2.mail_id = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L5_2 = L6_1.squad_join_open
    L6_2 = {}
    L7_2 = A1_2.squad_id
    L6_2.squad_id = L7_2
    L7_2 = math
    L7_2 = L7_2.floor
    L9_2 = L3_2
    L8_2 = L3_2.server_time
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L6_2.at = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = L8_1
  L7_2 = "join_open_squad"
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.exec_sync_command
  L7_2 = L4_2
  L8_2 = true
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = require
  L8_2 = "ui.message_box"
  L7_2 = L7_2(L8_2)
  if L5_2 then
    L8_2 = L6_2.squad
    if L8_2 then
      L8_2 = next
      L9_2 = L6_2.squad
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = log
        L8_2 = L8_2.debug
        L9_2 = L8_1
        L10_2 = "join_open_squad, success"
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.on_success
        L8_2()
        L8_2 = L3_2.model
        L8_2 = L8_2.actions
        L8_2 = L8_2.guild_chest
        L10_2 = L8_2
        L9_2 = L8_2.is_leaved
        L11_2 = L4_2.args
        L11_2 = L11_2.at
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = L7_2.show
          L10_2 = {}
          L11_2 = TRSTR
          L11_2 = L11_2["action.guild_chest.title"]
          L10_2.title = L11_2
          L11_2 = TRSTR
          L11_2 = L11_2["guild.join_leaved.chest_active"]
          L10_2.text = L11_2
          L9_2(L10_2)
        else
          L10_2 = L8_2
          L9_2 = L8_2.is_active
          L12_2 = L3_2
          L11_2 = L3_2.server_time
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
          if L9_2 then
            L9_2 = L7_2.show
            L10_2 = {}
            L11_2 = TRSTR
            L11_2 = L11_2["action.guild_chest.title"]
            L10_2.title = L11_2
            L11_2 = TRSTR
            L11_2 = L11_2["guild.join.chest_active"]
            L10_2.text = L11_2
            L9_2(L10_2)
          end
        end
        L9_2 = application
        L9_2 = L9_2.stat
        L10_2 = L9_2
        L9_2 = L9_2.send_event
        L11_2 = "alliance"
        L12_2 = {}
        L12_2.k1 = "alliance_join"
        L13_2 = A1_2.stat_k2
        L12_2.k2 = L13_2
        L13_2 = L6_2.squad
        L13_2 = L13_2.name
        L12_2.type = L13_2
        L9_2(L10_2, L11_2, L12_2)
    end
  end
  else
    L8_2 = A1_2.silent_failure
    if not L8_2 then
      L8_2 = L7_2.show
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2.ERROR
      L9_2.title = L10_2
      L11_2 = A0_2
      L10_2 = A0_2.handle_join_error
      L12_2 = L6_2
      L13_2 = "guild.error_join_guild"
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L9_2.text = L10_2
      L8_2(L9_2)
    end
    L8_2 = A1_2.on_failed
    L9_2 = A1_2
    L8_2(L9_2)
  end
end

L7_1.join_open_squad = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.join_open_squad
  L4_2 = A1_2
  L5_2 = true
  return L2_2(L3_2, L4_2, L5_2)
end

L7_1.join_recommended_squad = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = 0
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_members
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.role
    L10_2 = L1_1.guild_member_role
    L10_2 = L10_2.apprentice
    if L9_2 ~= L10_2 then
      L1_2 = L1_2 + 1
      L9_2 = A0_2._ctx
      L9_2 = L9_2.smartfox
      L10_2 = L9_2
      L9_2 = L9_2.is_user_online
      L11_2 = L8_2.uid
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 == true then
        L2_2 = L2_2 + 1
      end
    end
  end
  L4_2 = L2_2
  L5_2 = L1_2
  return L4_2, L5_2
end

L7_1.count_online = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.red_uid
  if L2_2 then
    L2_2 = A0_2._room
    if L2_2 then
      L2_2 = A0_2._room
      L3_2 = L2_2
      L2_2 = L2_2.private_message
      L4_2 = red_uid
      L5_2 = "accept"
      L6_2 = {}
      L6_2.type = "duel"
      L7_2 = A0_2._ctx
      L7_2 = L7_2.user_id
      L6_2.uid = L7_2
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = A1_2.battle_room
      if L2_2 then
        L2_2 = log
        L2_2 = L2_2.info
        L3_2 = "open battle room"
        L4_2 = battle_room
        L2_2(L3_2, L4_2)
        L2_2 = A0_2._ctx
        L2_2 = L2_2.smartfox
        L3_2 = L2_2
        L2_2 = L2_2.open_room
        L4_2 = battle_room
        return L2_2(L3_2, L4_2)
      end
    end
  end
end

L7_1.open_duel_room = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.is_joined
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L3_2 = A0_2
  L2_2 = A0_2.get_cached_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.chest_available_for_user
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2.user_id
  return L3_2(L4_2, L5_2, L6_2)
end

L7_1.has_expedition_chest = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = ipairs
  L3_2 = A1_2.members
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.ifind
    L8_2 = A0_2.members
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.uid
      L2_3 = L6_2.uid
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L8_2 then
      L9_2 = pairs
      L10_2 = A1_2.mode
      L10_2 = L12_1[L10_2]
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L6_2[L12_2]
        if not L14_2 then
          L14_2 = L13_2
        end
        L8_2[L12_2] = L14_2
      end
    end
  end
  L2_2 = A0_2.has_data
  L3_2 = A1_2.mode
  L2_2[L3_2] = true
end

L7_1.merge_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = 0
  L3_2 = A0_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.get_active
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L2_1.expedition_levels
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = ipairs
  L7_2 = L5_2.opponents
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.model
    L11_2 = L11_2.expedition_stat
    L12_2 = L10_2.opponent_id
    L13_2 = "_"
    L14_2 = A1_2
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L11_2 = L11_2.info
    L12_2 = L11_2.attacks
    L2_2 = L2_2 + L12_2
  end
  return L2_2
end

L7_1.get_attacks_count = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L8_1
  L5_2 = "_room_on_room_variable_guild_boss_souls_changed:"
  L6_2 = L0_1.tostringf
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = "server_time"
  L8_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = nil
  L4_2 = type
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L3_2 = A1_2.value
  end
  if not L3_2 then
    return
  end
  L4_2 = A0_2.self_guild_info
  if L4_2 then
    L4_2 = A0_2.self_guild_info
    L4_2 = L4_2.guild_boss_souls
    if L4_2 then
      L4_2 = A0_2.self_guild_info
      L4_2 = L4_2.guild_boss_souls
      L4_2 = L4_2 ~= L3_2
    end
    if L4_2 then
      L5_2 = A0_2.self_guild_info
      L5_2.guild_boss_souls = L3_2
      L6_2 = A0_2
      L5_2 = A0_2.update_self_guild
      L5_2(L6_2)
    end
  end
  L4_2 = A0_2.guild_delegate
  if L4_2 then
    L4_2 = A0_2.guild_delegate
    L4_2 = L4_2.on_guild_boss_souls_changed
    if L4_2 then
      L4_2 = A0_2.guild_delegate
      L5_2 = L4_2
      L4_2 = L4_2.on_guild_boss_souls_changed
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2.event_delegate
  if L4_2 then
    L4_2 = A0_2.event_delegate
    L4_2 = L4_2.on_guild_boss_souls_changed
    if L4_2 then
      L4_2 = A0_2.event_delegate
      L5_2 = L4_2
      L4_2 = L4_2.on_guild_boss_souls_changed
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

L7_1._room_on_room_variable_guild_boss_souls_changed = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    L3_2 = "need_guild_word"
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_joined
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    L3_2 = "need_guild_join"
    return L2_2, L3_2
  end
  L2_2 = pairs
  L3_2 = A0_2.model
  L3_2 = L3_2.battle_pass
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.model
    L7_2 = L7_2.battle_pass
    L7_2 = L7_2[L5_2]
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_id
      L8_2 = L8_2(L9_2)
      if L8_2 == A1_2 then
        L9_2 = L7_2
        L10_2 = nil
        return L9_2, L10_2
      end
    end
  end
  L2_2 = nil
  L3_2 = nil
  return L2_2, L3_2
end

L7_1.get_battle_pass = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_battle_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 0
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_progress
  return L3_2(L4_2)
end

L7_1.get_guild_battle_pass_progress = L15_1
return L7_1
