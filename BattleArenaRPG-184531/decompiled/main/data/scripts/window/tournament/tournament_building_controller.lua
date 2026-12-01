local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.tournament
  A0_2._tournament = L1_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2._tournament
    L5_2 = L4_2
    L4_2 = L4_2.get_current_season_id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_2.current_season
    if L4_2 == L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_active_wnd
      L5_2(L6_2)
    else
      L5_2 = A0_2._tournament
      L6_2 = L5_2
      L5_2 = L5_2.is_active
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[tournament_controller] show old wnd for season "
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
        L6_2 = A0_2
        L5_2 = A0_2.show_old_wnd
        L5_2(L6_2)
      else
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[tournament_controller] unknown tournament state for season "
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
    end
  else
    L4_2 = A0_2._tournament
    L5_2 = L4_2
    L4_2 = L4_2.is_active
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_old_wnd
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.show_top
      L4_2(L5_2)
    end
  end
end

L3_1.on_tournament_click = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L2_1.tournament_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_1.tournament_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.to
    if A1_2 >= L8_2 then
      L2_2 = L7_2.id
      break
    end
  end
  return L2_2
end

L3_1.get_last_season_id = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._tournament
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_old_wnd
    L3_2(L4_2)
  else
    L3_2 = require
    L4_2 = "window.tournament.top_tab_prev"
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._tournament
    L5_2 = L4_2
    L4_2 = L4_2.get_current_season_id
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_last_season_id
      L7_2 = L2_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
    end
    L5_2 = L3_2
    L6_2 = L4_2
    L7_2 = {}
    L7_2.not_active = true
    L8_2 = A0_2._tournament
    L9_2 = L8_2
    L8_2 = L8_2.get_league
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.league = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
  end
end

L3_1.on_season_complete = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.tournament.tournament_off_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L3_1.show_old_wnd = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.tournament.tournament_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L3_1.show_active_wnd = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.tournament.top_tab_prev"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._tournament
  L5_2 = L4_2
  L4_2 = L4_2.get_current_season_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_last_season_id
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  L7_2 = {}
  L7_2.not_active = true
  L8_2 = A0_2._tournament
  L9_2 = L8_2
  L8_2 = L8_2.get_league
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.league = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L3_1.show_top = L4_1
return L3_1
