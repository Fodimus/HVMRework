local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "loader.protocol"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = 10
L4_1 = 3
L5_1 = 10

function L6_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.processed = L1_2
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  A0_2.last_commit_time = L1_2
  A0_2.commit_timeout = 10
  A0_2.failed_count = 0
  A0_2.server_lock_till = nil
end

L2_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.processed
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.next_commit_time
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.schedule_commit
    L2_2(L3_2)
  end
end

L2_1.add_command = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = os
  L2_2 = L2_2.time
  L2_2 = L2_2()
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = A0_2.commit_timeout
  end
  L2_2 = L2_2 + L3_2
  A0_2.next_commit_time = L2_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "schedule commit at"
  L4_2 = A0_2.next_commit_time
  L2_2(L3_2, L4_2)
end

L2_1.schedule_commit = L6_1

function L6_1(A0_2)
  local L1_2
  A0_2.commit_timeout = 10
  A0_2.failed_count = 0
  A0_2.server_lock_till = nil
end

L2_1.restart = L6_1

function L6_1(A0_2)
  local L1_2
end

L2_1.sort_commands = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.commit_in_progress
  if L2_2 then
    L2_2 = A0_2.commit_in_progress
    L3_2 = L2_2
    L2_2 = L2_2.save
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.processed
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L0_1.copy
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L1_2
end

L2_1.save = L6_1

function L6_1(A0_2, A1_2)
  A0_2.processed = A1_2
end

L2_1.restore = L6_1
L6_1 = {}

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A0_2.commands
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A1_2
    L9_2 = L0_1.copy
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
end

L6_1.save = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.commands
  L3_2 = ipairs
  L4_2 = A1_2.processed
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  A1_2.processed = L2_2
end

L6_1.put_back = L7_1
L6_1.__index = L6_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.processed
  L1_2.commands = L2_2
  L2_2 = {}
  A0_2.processed = L2_2
  L2_2 = setmetatable
  L3_2 = L1_2
  L4_2 = L6_1
  return L2_2(L3_2, L4_2)
end

L2_1.commit = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  while true do
    L1_2 = commit_in_progress
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  A0_2.last_commit_time = L1_2
  A0_2.next_commit_time = nil
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "exec commit on"
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.commit
  L2_2 = L2_2(L3_2)
  A0_2.commit_in_progress = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_request_params
  L5_2 = L2_2.commands
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.exec
  L6_2 = L2_2.commands
  L7_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = type
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "table" then
      goto lbl_44
    end
  end
  L7_2 = L2_2
  L6_2 = L2_2.put_back
  L8_2 = A0_2
  L6_2(L7_2, L8_2)
  A0_2.commit_in_progress = nil
  L6_2 = false
  L7_2 = L5_2
  do return L6_2, L7_2 end
  goto lbl_45
  ::lbl_44::
  A0_2.commit_in_progress = nil
  ::lbl_45::
  L6_2 = true
  L7_2 = L4_2
  return L6_2, L7_2
end

L2_1.exec_commit = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  while true do
    L5_2 = A0_2.commit_in_progress
    if not L5_2 then
      break
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2()
    if A3_2 then
      L5_2 = A3_2
      L5_2 = L5_2()
      if L5_2 then
        L5_2 = false
        L6_2 = "canceled"
        return L5_2, L6_2
      end
    end
  end
  L5_2 = os
  L5_2 = L5_2.time
  L5_2 = L5_2()
  L6_2 = A0_2.server_lock_till
  if L6_2 then
    L6_2 = A0_2.server_lock_till
    if L5_2 < L6_2 then
      L6_2 = false
      L7_2 = {}
      L7_2.error = "too_early"
      L7_2.text = "Server lock"
      return L6_2, L7_2
    end
  end
  A0_2.last_commit_time = L5_2
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "exec server command on"
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.commit
  L6_2 = L6_2(L7_2)
  A0_2.commit_in_progress = L6_2
  L7_2 = L0_1.copy
  L8_2 = L6_2.commands
  L7_2 = L7_2(L8_2)
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L7_2
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = nil
  L9_2 = nil
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    if A0_3 then
      L2_3 = type
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      if L2_3 == "table" then
        goto lbl_21
      end
    end
    L2_3 = L6_2
    L3_3 = L2_3
    L2_3 = L2_3.put_back
    L4_3 = A0_2
    L2_3(L3_3, L4_3)
    A0_2.commit_in_progress = nil
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.handle_error
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L9_2 = L2_3
    L2_3 = false
    L8_2 = L2_3
    goto lbl_32
    ::lbl_21::
    A0_2.next_commit_time = nil
    A0_2.commit_in_progress = nil
    L2_3 = true
    L8_2 = L2_3
    L2_3 = A4_2
    if L2_3 then
      L2_3 = A4_2
      L3_3 = A0_3
      L2_3(L3_3)
    end
    L9_2 = A0_3
    ::lbl_32::
  end
  
  L12_2 = A0_2
  L11_2 = A0_2.setup_request_params
  L13_2 = L7_2
  L14_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L1_1
  L13_2 = L12_2
  L12_2 = L12_2.exec_async
  L14_2 = L7_2
  L15_2 = L11_2
  L16_2 = L10_2
  L12_2(L13_2, L14_2, L15_2, L16_2)
  while true do
    L12_2 = type
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    if L12_2 ~= "nil" then
      break
    end
    L12_2 = coroutine
    L12_2 = L12_2.yield
    L12_2()
    if A3_2 then
      L12_2 = A3_2
      L12_2 = L12_2()
      if L12_2 then
        L12_2 = false
        L13_2 = "canceled"
        return L12_2, L13_2
      end
    end
  end
  L12_2 = L8_2
  L13_2 = L9_2
  return L12_2, L13_2
end

L2_1.exec_server_command = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.commit_in_progress
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.processed
  L2_2 = #L2_2
  if L2_2 == 0 then
    L2_2 = A0_2.sync_empty
    if not L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = nil
  L3_2 = os
  L3_2 = L3_2.time
  L3_2 = L3_2()
  L4_2 = A0_2.server_lock_till
  if L4_2 then
    L4_2 = A0_2.server_lock_till
    if L3_2 < L4_2 then
      L4_2 = false
      L5_2 = {}
      L5_2.error = "too_early"
      L5_2.text = "Server lock"
      return L4_2, L5_2
    end
  end
  L4_2 = A0_2.next_commit_time
  if L4_2 then
    L4_2 = A0_2.next_commit_time
    if not (L3_2 > L4_2) then
      goto lbl_64
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.exec_commit
  L4_2, L5_2 = L4_2(L5_2)
  if not L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.handle_error
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    L6_2 = A0_2.failed_count
    L6_2 = L6_2 + 1
    A0_2.failed_count = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_timeout_after_fail
    L8_2 = A0_2.failed_count
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.schedule_commit
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.failed_count
    L8_2 = L4_1
    if L7_2 > L8_2 then
      L7_2 = false
      L8_2 = L5_2
      return L7_2, L8_2
    end
  else
    A0_2.sync_empty = false
    A0_2.failed_count = 0
    L2_2 = L5_2
  end
  ::lbl_64::
  L4_2 = A0_2.next_commit_time
  if not L4_2 then
    L4_2 = A0_2.processed
    L4_2 = #L4_2
    if 0 < L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.schedule_commit
      L4_2(L5_2)
    end
  end
  L4_2 = true
  L5_2 = L2_2
  return L4_2, L5_2
end

L2_1.process = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "table" then
    L2_2 = A1_2.code
    if L2_2 == 425 then
      L2_2 = json
      L2_2 = L2_2.decode
      L3_2 = A1_2.text
      L2_2 = L2_2(L3_2)
      L3_2 = L5_1
      if L2_2 then
        L4_2 = L2_2.estimated
        if L4_2 then
          L4_2 = L2_2.estimated
          L3_2 = L4_2 / 1000
        end
      end
      L4_2 = os
      L4_2 = L4_2.time
      L4_2 = L4_2()
      L4_2 = L4_2 + L3_2
      A0_2.server_lock_till = L4_2
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "got error 425. Lock command queue for"
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = {}
      L4_2.error = "too_early"
      L4_2.text = "Server lock"
      return L4_2
  end
  else
    return A1_2
  end
end

L2_1.handle_error = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = os
  L2_2 = L2_2.time
  L2_2 = L2_2()
  L2_2 = L2_2 - 1
  A0_2.next_commit_time = L2_2
  if A1_2 then
    A0_2.sync_empty = true
  end
end

L2_1.force_commit = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.squad_world_id
    if L10_2 then
      if not L3_2 then
        L3_2 = L9_2.squad_world_id
      end
      L9_2.squad_world_id = nil
    else
      L10_2 = L9_2.guild_changes
      if L10_2 then
        L10_2 = L9_2.guild_changes
        if L10_2 ~= "" then
          L4_2 = true
        end
      end
    end
  end
  L3_2 = L4_2 or L3_2
  if not L3_2 and L4_2 then
    L3_2 = 1
  end
  if A2_2 then
    A2_2.update_squad_world = L3_2
  else
    if L3_2 then
      L5_2 = {}
      L5_2.update_squad_world = L3_2
      if L5_2 then
        goto lbl_41
        A2_2 = L5_2 or A2_2
      end
    end
    A2_2 = nil
  end
  ::lbl_41::
  return A2_2
end

L2_1.setup_request_params = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.processed
  return L1_2
end

L2_1.get_processed = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.processed
  L1_2 = #L1_2
  L1_2 = A0_2.commit_in_progress
  L1_2 = L1_2 == 0 and L1_2
  return L1_2
end

L2_1.is_empty = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.commit_in_progress
  return L1_2
end

L2_1.in_progress = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = 1.5 ^ A1_2
  L4_2 = L3_1
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = math
  L3_2 = L3_2.random
  L4_2 = -30
  L5_2 = 30
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 / 100
  L3_2 = L3_2 * L2_2
  L2_2 = L2_2 + L3_2
  L3_2 = L0_1.round
  L4_2 = L2_2
  L5_2 = 0
  return L3_2(L4_2, L5_2)
end

L2_1.get_timeout_after_fail = L7_1
return L2_1
