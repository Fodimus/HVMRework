local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "battle.pvp_battle"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = L0_1
L2_1 = L2_1(L3_1)
L3_1 = "[pvp-bot]"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L3_1
  L4_2 = "setup"
  L2_2(L3_2, L4_2)
  L2_2 = os
  L2_2 = L2_2.timems
  L2_2 = L2_2()
  L2_2 = L2_2 / 1000
  A0_2.start_time = L2_2
  L2_2 = A0_2.start_time
  A0_2.prev_sync_time = L2_2
  A0_2.ts = 0
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.setup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.setup = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._closed
  if L2_2 then
    return
  end
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.is_playing
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.complete
    if not L2_2 then
      L2_2 = A0_2._saved_data
      if L2_2 then
        L2_2 = os
        L2_2 = L2_2.timems
        L2_2 = L2_2()
        L2_2 = L2_2 / 1000
        L4_2 = A0_2
        L3_2 = A0_2.get_speedup
        L3_2 = L3_2(L4_2)
        L4_2 = A0_2.ts
        L5_2 = A0_2.prev_sync_time
        L5_2 = L2_2 - L5_2
        L5_2 = L3_2 * L5_2
        L6_2 = A0_2.model
        L6_2 = L6_2.tick_interval
        L5_2 = L5_2 / L6_2
        L4_2 = L4_2 + L5_2
        A0_2.ts = L4_2
        A0_2.prev_sync_time = L2_2
        L4_2 = A0_2._saved_data
        L5_2 = math
        L5_2 = L5_2.floor
        L6_2 = A0_2.ts
        L5_2 = L5_2(L6_2)
        L4_2.ts = L5_2
        L4_2 = A0_2._reconnection
        if not L4_2 then
          L4_2 = L2_1.baseclass
          L4_2 = L4_2.on_sync_response
          L5_2 = A0_2
          L6_2 = A0_2._saved_data
          L4_2(L5_2, L6_2)
        end
        A0_2._saved_data = nil
      end
    end
  end
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.update = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get_ticks
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.actions
  L2_2.actions = L3_2
  L3_2 = L1_2.id
  L2_2.id = L3_2
  L3_2 = L1_2.battle_id
  L2_2.battle_id = L3_2
  A0_2._saved_data = L2_2
end

L2_1.get_ticks = L4_1

function L4_1(A0_2, A1_2)
end

L2_1.process_ping_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.process_ping_data
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._reconnection
  if L2_2 then
    L2_2 = L2_1.baseclass
    L2_2 = L2_2.on_sync_response
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_sync_response = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.set_speedup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.set_speedup = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = L2_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
end

L2_1.upgrade = L4_1
return L2_1
