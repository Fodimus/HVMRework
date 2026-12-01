local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "battle.replay_battle"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = L3_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.player_camp
  L5_2 = L1_1.camp
  L5_2 = L5_2.right
  L4_2 = L4_2 == L5_2
  A0_2.player = A2_2
  A0_2.opponent = A3_2
  L5_2 = L4_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2 or nil
  if not A0_2 then
    L1_2 = 1
  end
  if L1_2 < 1 then
    L1_2 = 1
  end
  L2_2 = L2_1.pvp_arena_leagues
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L3_2 = L3_2.id
  if L1_2 > L3_2 then
    L1_2 = L3_2
  end
  return L1_2
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.model
  L1_2 = L1_2.player_color
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.player_color
    A0_2._my_color = L1_2
    L1_2 = A0_2.model
    L1_2 = L1_2.enemy_color
    A0_2._opp_color = L1_2
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "pvp_replay_battle:start"
    L3_2 = A0_2._my_color
    L4_2 = A0_2._opp_color
    L1_2(L2_2, L3_2, L4_2)
  end
  L1_2 = A0_2.model
  L1_2 = L1_2.start_ticks
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.start_ticks
    if 0 < L1_2 then
      L1_2 = A0_2.model
      L2_2 = A0_2.model
      L2_2 = L2_2.start_ticks
      L2_2 = L2_2 - 1
      L1_2.tick = L2_2
    end
  end
end

L4_1.start = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._last_background_league
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_background_league
    L1_2 = L1_2(L2_2)
    A0_2._last_background_league = L1_2
  end
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/bg_arena_"
  L3_2 = A0_2._last_background_league
  L2_2 = L2_2 .. L3_2
  return L1_2(L2_2)
end

L4_1.get_background_file = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L1_2 = L1_2.league
  if not L1_2 then
    L2_2 = require
    L3_2 = "client.context"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L5_2 = L4_2
    L4_2 = L4_2.get_current_league
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L1_2 = L4_2
  end
  return L1_2
end

L4_1.get_background_league = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.create_background
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.background
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
    L2_2 = L2_2 / L1_2
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2.background
    L4_2 = L4_2.Width
    L3_2 = L3_2 / L4_2
    if L2_2 < L3_2 then
      L2_2 = L3_2
    end
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.background
    L5_2 = L5_2.Width
    L5_2 = L5_2 * L2_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L5_2 = L5_2 - L6_2
    L5_2 = -L5_2
    L5_2 = L5_2 / 2
    L4_2.TranslateX = L5_2
  end
end

L4_1.create_background = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1
  L2_2 = A0_2.player
  L2_2 = L2_2.league
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1
  L3_2 = A0_2.opponent
  L3_2 = L3_2.league
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.background
  L5_2 = L4_2
  L4_2 = L4_2.Load
  L6_2 = application
  L6_2 = L6_2.background_file
  L7_2 = "gamedata/art/backgrounds/bg_arena_"
  L8_2 = L3_2
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.load_background = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_opp_emoji
    if L2_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.on_opp_emoji
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "no ui"
    L2_2(L3_2)
  end
end

L4_1.on_opp_emoji = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_my_emoji
    if L2_2 then
      L2_2 = A0_2.ui
      L3_2 = L2_2
      L2_2 = L2_2.on_my_emoji
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "no ui"
    L2_2(L3_2)
  end
end

L4_1.on_my_emoji = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "pvp_replay_battle:process_log_event"
  L4_2 = L3_1.tostring
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.e
  if L2_2 == "emj" then
    L2_2 = A1_2.c
    L3_2 = A0_2._opp_color
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.on_opp_emoji
      L4_2 = {}
      L5_2 = A1_2.m
      L4_2.type = L5_2
      L5_2 = A1_2.v
      L4_2.variant = L5_2
      L2_2(L3_2, L4_2)
  end
  else
    L2_2 = A1_2.e
    if L2_2 == "emj" then
      L2_2 = A1_2.c
      L3_2 = A0_2._my_color
      if L2_2 == L3_2 then
        L3_2 = A0_2
        L2_2 = A0_2.on_my_emoji
        L4_2 = {}
        L5_2 = A1_2.m
        L4_2.type = L5_2
        L5_2 = A1_2.v
        L4_2.variant = L5_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L4_1.process_log_event = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_unit_dead
    if L2_2 then
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.add_popup
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.icon_soul
      L4_2.str = L5_2
      L4_2.pause = 0.5
      
      function L5_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2.ui
        L2_3 = L1_3
        L1_3 = L1_3.on_unit_dead
        L3_3 = A0_3
        L4_3 = A1_2.delegate
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L4_2.on_end = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.show_soul = L6_1
return L4_1
