local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.pvp_arena.pvp_arena_league_change_modal"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)
L5_1.name = "pvp_arena_league_change"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.start_league = nil
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  if not A2_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == "pvp_arena_league_change" then
      L8_2 = L7_2.first_time
      if L8_2 then
        A0_2.show_reward = true
      end
      L8_2 = A0_2.start_league
      if not L8_2 then
        L8_2 = L7_2.start_league
        A0_2.start_league = L8_2
      end
      L8_2 = A1_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.pvp_arena
      L9_2 = L8_2
      L8_2 = L8_2.get_current_league
      L11_2 = A1_2
      L10_2 = A1_2.server_time
      L10_2, L11_2 = L10_2(L11_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      A0_2.show_league = L8_2
      A0_2.triggered = true
    end
  end
end

L5_1.process = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = 0
  L2_2 = 0
  L3_2 = A0_2.start_league
  if L3_2 then
    L3_2 = A0_2.start_league
    if L3_2 ~= 0 then
      L1_2 = A0_2.start_league
    end
  end
  L3_2 = A0_2.show_league
  if L3_2 then
    L3_2 = A0_2.show_league
    if L3_2 ~= 0 then
      L2_2 = A0_2.show_league
    end
  end
  L3_2 = A0_2.show_reward
  if L3_2 then
    L3_2 = L2_1.pvp_arena_leagues
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L3_2 = L3_2.open_rewards
  end
  L4_2 = L4_1
  L5_2 = {}
  L5_2.prev_league = L1_2
  L5_2.next_league = L2_2
  L5_2.rewards = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.show
  L4_2(L5_2)
  A0_2.start_league = nil
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.present
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.show_reward = false
end

L5_1.present = L6_1
return L5_1
