local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "loader.version"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = 1
L4_1 = {}
L5_1 = L3_1 - 0.05
L6_1 = L3_1 + 0.1
L4_1[1] = L5_1
L4_1[2] = L6_1
L5_1 = 0.95
L6_1 = 2.25
L7_1 = 0.5
L8_1 = 1
L9_1 = L3_1 * 3
L9_1 = L9_1 / 4
L10_1 = L3_1 - L9_1

function L11_1(A0_2)
  local L1_2
  A0_2._current_net_lag = 0
  A0_2._last_sync_time = 0
  A0_2._sync_active = nil
  A0_2._target_tick = 0
  A0_2._play_speed = 1
  A0_2._sync_target = 0
  A0_2._request_id = 0
  A0_2._force_sync = false
  L1_2 = L9_1
  L1_2 = L1_2 / 2
  A0_2._sync_timeout = L1_2
end

L2_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  L2_2 = L2_2 / 1000
  A0_2._sync_active = L2_2
  A0_2._force_sync = false
  L2_2 = A0_2.log
  L3_2 = "start_sync at"
  L4_2 = A0_2._sync_active
  L2_2(L3_2, L4_2)
end

L2_1.start_sync = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  A0_2._sync_active = nil
  L2_2 = A0_2
  L1_2 = A0_2.force_sync
  L1_2(L2_2)
end

L2_1.on_connection_restored = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._request_id
  L2_2 = L2_2 + 1
  A0_2._request_id = L2_2
  L2_2 = A0_2._target_tick
  A1_2.last_ts = L2_2
  L2_2 = A0_2._my_color
  L3_2 = A0_2._request_id
  L2_2 = L2_2 .. L3_2
  A0_2._last_sync_id = L2_2
  L2_2 = A0_2._last_sync_id
  A1_2.id = L2_2
end

L2_1.fill_sync_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ts
  L3_2 = false
  L4_2 = os
  L4_2 = L4_2.timems
  L4_2 = L4_2()
  L4_2 = L4_2 / 1000
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = A0_2._last_sync_id
    if L5_2 then
      L5_2 = A1_2.id
      L6_2 = A0_2._last_sync_id
      if L5_2 == L6_2 then
        goto lbl_31
      end
    end
  end
  L5_2 = A0_2.log
  L6_2 = "diffrent sync"
  L7_2 = A1_2.id
  L8_2 = A0_2._last_sync_id
  L5_2(L6_2, L7_2, L8_2)
  L3_2 = true
  L5_2 = A0_2._target_tick
  if L2_2 < L5_2 then
    L5_2 = A0_2.log
    L6_2 = "skip"
    L5_2(L6_2)
    L5_2 = false
    return L5_2
  end
  ::lbl_31::
  A0_2._last_sync_time = L4_2
  A0_2._target_tick = L2_2
  if not L3_2 then
    L5_2 = A0_2._sync_active
    if L5_2 then
      L5_2 = A0_2._sync_active
      L5_2 = L4_2 - L5_2
      if L5_2 then
        goto lbl_43
      end
    end
    L5_2 = 0
    ::lbl_43::
    A0_2._current_net_lag = L5_2
    L6_2 = A0_2._good_lag
    if not L6_2 then
      A0_2._good_lag = L5_2
    else
      L6_2 = A0_2._good_lag
      L6_2 = L6_2 * 0.9
      L7_2 = L5_2 * 0.1
      L6_2 = L6_2 + L7_2
      A0_2._good_lag = L6_2
    end
    A0_2._sync_active = nil
    L6_2 = A0_2.log
    L7_2 = "sync result <"
    L8_2 = A0_2._target_tick
    L9_2 = "sync_time:"
    L10_2 = L5_2
    L11_2 = "at"
    L12_2 = A0_2._last_sync_time
    L13_2 = L0_1.tostring
    L14_2 = A1_2
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2._sync_target
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  else
    L5_2 = A0_2.log
    L6_2 = "other sync result <"
    L7_2 = A0_2._target_tick
    L8_2 = L0_1.tostring
    L9_2 = A1_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L5_2 = L9_1
  L5_2 = L4_2 + L5_2
  L6_2 = A0_2._current_net_lag
  L6_2 = L6_2 * 2
  L5_2 = L5_2 - L6_2
  A0_2._sync_target = L5_2
  L5_2 = true
  return L5_2
end

L2_1.process_sync_result = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._force_sync = true
end

L2_1.force_sync = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  L2_2 = L2_2 / 1000
  L3_2 = A0_2._sync_active
  if L3_2 then
    L3_2 = A0_2._good_lag
    if L3_2 then
      L3_2 = A0_2._sync_active
      L4_2 = A0_2._good_lag
      L3_2 = L3_2 + L4_2
      if L2_2 > L3_2 then
        L3_2 = A0_2.log
        L4_2 = "force resync"
        L5_2 = A0_2._good_lag
        L3_2(L4_2, L5_2)
        A0_2._good_lag = nil
        L3_2 = true
        return L3_2
      end
    end
    L3_2 = A0_2._sync_active
    L4_2 = A0_2._sync_timeout
    L3_2 = L3_2 + L4_2
    if L2_2 > L3_2 then
      L3_2 = A0_2.log
      L4_2 = "force resync"
      L3_2(L4_2)
      L3_2 = true
      return L3_2
    end
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2._force_sync
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2._target_tick
  L3_2 = L3_2 - A1_2
  L4_2 = A0_2.tick_interval
  L3_2 = L3_2 * L4_2
  L4_2 = L10_1
  if L3_2 < L4_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2._sync_target
  L3_2 = L2_2 >= L3_2
  return L3_2
end

L2_1.need_sync = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = 1
  L4_2 = A0_2 / A1_2
  return L2_2(L3_2, L4_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2._target_tick
  if A1_2 >= L3_2 then
    L3_2 = A0_2._play_speed
    L4_2 = L5_1
    if L3_2 ~= L4_2 then
      L3_2 = A0_2.log
      L4_2 = "stop world"
      L3_2(L4_2)
      L3_2 = L5_1
      A0_2._play_speed = L3_2
    end
    L3_2 = 0
    return L3_2
  end
  L3_2 = os
  L3_2 = L3_2.timems
  L3_2 = L3_2()
  L3_2 = L3_2 / 1000
  L4_2 = A0_2._target_tick
  L5_2 = A0_2._last_sync_time
  L5_2 = L3_2 - L5_2
  L6_2 = A0_2.tick_interval
  L5_2 = L5_2 / L6_2
  L4_2 = L4_2 + L5_2
  L5_2 = L4_2 - A1_2
  L6_2 = A0_2.tick_interval
  L5_2 = L5_2 * L6_2
  L6_2 = L4_1[2]
  if L5_2 > L6_2 then
    L6_2 = A0_2._play_speed
    L7_2 = L7_1
    L7_2 = L7_2 * A2_2
    L8_2 = L11_1
    L9_2 = L3_1
    L9_2 = L5_2 - L9_2
    L10_2 = L7_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2 * L8_2
    L6_2 = L6_2 + L7_2
    A0_2._play_speed = L6_2
    L6_2 = A0_2._play_speed
    L7_2 = L6_1
    if L6_2 > L7_2 then
      L6_2 = L6_1
      A0_2._play_speed = L6_2
    end
  else
    L6_2 = L4_1[1]
    if L5_2 < L6_2 then
      L6_2 = A0_2._play_speed
      L7_2 = L8_1
      L7_2 = L7_2 * A2_2
      L8_2 = L11_1
      L9_2 = L3_1
      L9_2 = L9_2 - L5_2
      L10_2 = L3_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L7_2 * L8_2
      L6_2 = L6_2 - L7_2
      A0_2._play_speed = L6_2
      L6_2 = A0_2._play_speed
      L7_2 = L5_1
      if L6_2 < L7_2 then
        L6_2 = L5_1
        A0_2._play_speed = L6_2
      end
    end
  end
  L6_2 = A0_2._play_speed
  return L6_2
end

L2_1.get_speed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = os
  L1_2 = L1_2.timems
  L1_2 = L1_2()
  L1_2 = L1_2 / 1000
  L2_2 = A0_2._target_tick
  L3_2 = A0_2._last_sync_time
  L3_2 = L1_2 - L3_2
  L4_2 = A0_2.tick_interval
  L3_2 = L3_2 / L4_2
  L2_2 = L2_2 + L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 + 1
  return L3_2
end

L2_1.get_action_tick = L12_1
return L2_1
