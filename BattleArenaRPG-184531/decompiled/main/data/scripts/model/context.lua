local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.data_storage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.structured_data_storage"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "bit32"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.md5"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.quests_processor"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.guild_context"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = "gamedata/specs/data_storage_structure.lua"

function L12_1(A0_2, ...)
  local L1_2
  L1_2 = L9_1
  L1_2 = L1_2()
  A0_2.guild = L1_2
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.data_storage = A1_2
  L2_2 = L2_1
  L3_2 = A0_2
  L4_2 = false
  L5_2 = L11_1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.ds = L2_2
  L2_2 = L2_1
  L3_2 = A0_2
  L4_2 = true
  L5_2 = L11_1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.model = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.ds
  L2_2 = L2_2(L3_2)
  A0_2.quests_processor = L2_2
  L2_2 = A0_2.ds
  L3_2 = A0_2.model
  L2_2._slave = L3_2
  L2_2 = A0_2.quests_processor
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.command_server_time
    return L1_3(L2_3)
  end
  
  L2_2.server_time = L3_2
  L2_2 = L3_1
  L2_2 = L2_2()
  A0_2.rand = L2_2
  L2_2 = A0_2
  L3_2 = A0_2.rand
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2
    L2_3 = L1_3
    L1_3 = L1_3.rand32
    return L1_3(L2_3)
  end
  
  L3_2.rand32 = L4_2
  L3_2 = A0_2.rand
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = L3_1
    L1_3 = L1_3()
    L2_3 = L2_2.data_storage
    L3_3 = L2_3
    L2_3 = L2_3.get
    L4_3 = "user"
    L5_3 = "stats"
    L6_3 = "random"
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L2_3 = 0
    end
    
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4
      L1_4 = L3_1.hash_random32
      L2_4 = assert
      L3_4 = L2_2.user_id
      L2_4 = L2_4(L3_4)
      L3_4 = L2_3
      L1_4 = L1_4(L2_4, L3_4)
      L2_4 = L2_3
      L2_4 = L2_4 + 1
      L2_3 = L2_4
      return L1_4
    end
    
    L1_3.rand32 = L3_3
    return L1_3
  end
  
  L3_2.wrap = L4_2
end

L10_1.set_data_storage = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "unknown"
  return L1_2
end

L10_1.get_platform = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.band
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.flags
  L3_2 = 1
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2 ~= 0
  return L1_2
end

L10_1.is_developer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.band
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.flags
  L3_2 = 8
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2 ~= 0
  return L1_2
end

L10_1.is_screen_preview = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.band
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.flags
  L3_2 = 16
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2 ~= 0
  return L1_2
end

L10_1.is_force_ui_60fps = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.band
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.flags
  L3_2 = 32
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2 ~= 0
  return L1_2
end

L10_1.is_show_video_buttons = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1
  L2_2 = L1_2
  L1_2 = L1_2.is_canvas
  L4_2 = A0_2
  L3_2 = A0_2.get_platform
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L10_1.is_canvas = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "user"
  L5_2 = "stats"
  L6_2 = "random"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L3_1.hash_random32
  L4_2 = A0_2.user_id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not A1_2 then
    L4_2 = A0_2.data_storage
    L5_2 = L4_2
    L4_2 = L4_2.set
    L6_2 = "user"
    L7_2 = "stats"
    L8_2 = "random"
    L9_2 = L2_2 + 1
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  return L3_2
end

L10_1.rand32 = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L6_1.sum
  L3_2 = A0_2.user_id
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  L6_2 = L5_1.bxor
  L7_2 = L5_1.bxor
  L8_2 = L5_1.bxor
  L9_2 = L2_2
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "calculated test_group: "
  L9_2 = A0_2.user_id
  L10_2 = L6_2
  L11_2 = A1_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = math
  L7_2 = L7_2.fmod
  L8_2 = L6_2
  L9_2 = A1_2
  return L7_2(L8_2, L9_2)
end

L10_1.get_test_group = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = log
  L3_2 = L3_2.error
  L4_2 = "failed execute "
  L5_2 = A1_2.name
  L6_2 = ": "
  L7_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2(L4_2)
end

L10_1.report_error = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L10_1.append_result = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.current_command
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "emmit_event"
    L4_2 = L0_1.tostring
    L5_2 = A1_2
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2.current_command
    L2_2 = L2_2.events
    if not L2_2 then
      L2_2 = A0_2.current_command
      L3_2 = {}
      L2_2.events = L3_2
    end
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.current_command
    L3_2 = L3_2.events
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "emmit_event outside command execution"
    L2_2(L3_2)
  end
end

L10_1.emmit_event = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.exec_time
  return L1_2
end

L10_1.command_server_time = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.quests_processor
  L3_2 = L2_2
  L2_2 = L2_2.process
  L4_2 = A1_2
  L5_2 = A0_2.exec_time
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._process_command_events = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.begin_cmd_execute
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.current_command = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.execute
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2._process_command_events
  L4_2 = A1_2.quest_events
  if not L4_2 then
    L4_2 = {}
  end
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.execute_follow
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.end_cmd_execute
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.current_command = nil
end

L10_1._execute_command = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.required_context
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.require_guild_context = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  A0_2.named_events = L2_2
  L2_2 = assert
  L3_2 = A0_2.data_storage
  L2_2(L3_2)
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "#### exec command start #####"
  L4_2 = A1_2.name
  L2_2(L3_2, L4_2)
  L2_2 = xpcall
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3._execute_command
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = type
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    if L1_3 == "string" then
      L1_3 = {}
      L1_3.code = "runtime"
      L1_3.text = A0_3
      L2_3 = debug
      L2_3 = L2_3.traceback
      L3_3 = nil
      L4_3 = 2
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.backtrace = L2_3
      return L1_3
    end
    return A0_3
  end
  
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = nil
  if L2_2 then
    L5_2 = A0_2.data_storage
    L6_2 = L5_2
    L5_2 = L5_2.get_changes
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.append_result
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.data_storage
    L6_2 = L5_2
    L5_2 = L5_2.commit
    L5_2(L6_2)
  else
    L5_2 = A0_2.data_storage
    L6_2 = L5_2
    L5_2 = L5_2.rollback
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.report_error
    L7_2 = A1_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "#### exec command failed #####"
    L7_2 = A1_2.name
    L5_2(L6_2, L7_2)
    L5_2 = false
    return L5_2
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "#### exec command success #####"
  L7_2 = A1_2.name
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  return L5_2
end

L10_1.execute = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = A0_2.exec_time
  end
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L5_2 = L4_1.day_of_time_less
  L6_2 = L3_2 - L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 * 24
  L6_2 = L6_2 * 3600
  L6_2 = L6_2 + L4_2
  L7_2 = assert
  L8_2 = L3_2 >= L6_2
  L7_2(L8_2)
  return L6_2
end

L10_1.get_begin_of_the_day = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = A0_2.exec_time
  end
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L5_2 = L4_1.day_of_time_less
  L6_2 = L3_2 - L4_2
  L7_2 = A0_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  L6_2 = L6_2 + L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 * 24
  L6_2 = L6_2 * 3600
  L6_2 = L6_2 + L4_2
  L7_2 = A0_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  L6_2 = L6_2 - L7_2
  L7_2 = assert
  L8_2 = L3_2 >= L6_2
  L7_2(L8_2)
  return L6_2
end

L10_1.get_begin_of_local_day = L12_1

function L12_1(A0_2, ...)
  local L1_2
end

L10_1.send_delayed_action_to_recepient = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L10_1.send_push_notifications = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = string
  L1_2 = L1_2.find
  L2_2 = A0_2
  L3_2 = "bot_"
  L4_2 = 1
  L5_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L1_2 == 1
  return L1_2
end

L10_1.is_bot = L12_1
return L10_1
