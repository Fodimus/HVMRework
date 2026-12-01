local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.actions.depths_chaos.top_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "dc_prev_top_wnd"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = {}
  end
  A0_2.layout = "ui/titans/top_prev.layout"
  A0_2.element_layout = "ui/actions/depths_chaos/prev_top_player_cell.layout"
  A0_2.season_id = A1_2
  L4_2 = L3_2.not_active
  A0_2.not_active = L4_2
  L4_2 = L3_2.group_id
  if not L4_2 then
    L4_2 = 1
  end
  A0_2.group_id = L4_2
  L4_2 = A0_2.group_id
  A0_2.my_league = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_league_data
  L4_2(L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.depths_chaos_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.group_id
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.league
    A0_2.league = L2_2
    L2_2 = 0
    L3_2 = ipairs
    L4_2 = L1_1.depths_chaos_leagues
    L4_2 = L4_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.league
      L9_2 = A0_2.league
      if L8_2 == L9_2 then
        L2_2 = L2_2 + 1
        L8_2 = L7_2.id
        L9_2 = A0_2.group_id
        if L8_2 == L9_2 then
          break
        end
      end
    end
    A0_2.group_counter = L2_2
  else
    A0_2.league = 1
    A0_2.group_counter = 1
  end
end

L4_1.fill_league_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.depths_chaos_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  A0_2.season_def = L1_2
end

L4_1.fill_season_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_league_info
  L1_2(L2_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  A0_2.self_index = -1
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_league_info
  L1_2(L2_2)
end

L4_1.reload_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = 1
  L2_2 = L1_1.depths_chaos_leagues
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = A0_2.group_id
  if L1_2 >= L3_2 then
    A0_2.group_id = L2_2
  else
    L3_2 = A0_2.group_id
    L3_2 = L3_2 - 1
    A0_2.group_id = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_league_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.reload_data
  L3_2(L4_2)
end

L4_1.on_window_next_pressed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.depths_chaos_leagues
  L1_2 = L1_2.by_id_sorted
  L1_2 = #L1_2
  L2_2 = A0_2.group_id
  if L1_2 <= L2_2 then
    A0_2.group_id = 1
  else
    L2_2 = A0_2.group_id
    L2_2 = L2_2 + 1
    A0_2.group_id = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_league_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.reload_data
  L2_2(L3_2)
end

L4_1.on_window_prev_pressed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = "-"
  L3_2 = A0_2
  L2_2 = A0_2.is_my_league
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.self_index
    if L2_2 ~= -1 then
      L2_2 = A0_2.elements
      L3_2 = A0_2.self_index
      L2_2 = L2_2[L3_2]
      if not L2_2 then
        L3_2 = A0_2._bottom_players
        L3_2 = L3_2.elements
        if not L3_2 then
          L4_2 = A0_2.root
          L5_2 = L4_2
          L4_2 = L4_2.findWidget
          L6_2 = "user_place"
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = TRSTR
          L5_2 = L5_2["tournament.user_place_lable"]
          L6_2 = " -"
          L5_2 = L5_2 .. L6_2
          L4_2.caption = L5_2
          L4_2 = A0_2.root
          L5_2 = L4_2
          L4_2 = L4_2.findWidget
          L6_2 = "user_rating"
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = TRSTR
          L5_2 = L5_2["eq_arena.rating_title"]
          L6_2 = " "
          L7_2 = L1_2
          L5_2 = L5_2 .. L6_2 .. L7_2
          L4_2.caption = L5_2
          return
        end
        L4_2 = A0_2.self_index
        L5_2 = A0_2.elements
        L5_2 = #L5_2
        L4_2 = L4_2 - L5_2
        L2_2 = L3_2[L4_2]
      end
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "user_place"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = TRSTR
      L4_2 = L4_2["tournament.user_place_lable"]
      L5_2 = " "
      L6_2 = L2_2.p
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2.caption = L4_2
      L3_2 = L3_1.int_to_string
      L4_2 = L2_2.s
      if not L4_2 then
        L4_2 = 0
      end
      L3_2 = L3_2(L4_2)
      L1_2 = L3_2
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "user_rating"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = TRSTR
      L4_2 = L4_2["eq_arena.rating_title"]
      L5_2 = " "
      L6_2 = L1_2
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2.caption = L4_2
    else
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "user_place"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L3_2 = L3_2["tournament.user_place_lable"]
      L4_2 = " -"
      L3_2 = L3_2 .. L4_2
      L2_2.caption = L3_2
    end
  end
end

L4_1.update_header = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.my_league
  L2_2 = A0_2.group_id
  L1_2 = L1_2 == L2_2
  return L1_2
end

L4_1.is_my_league = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "top_league_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.challenge
  L4_2 = "league_"
  L5_2 = A0_2.league
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.image = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "league_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "challenge.league."
  L5_2 = A0_2.league
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L4_2 = " "
  L5_2 = A0_2.group_counter
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L4_1.setup_league_info = L5_1
return L4_1
