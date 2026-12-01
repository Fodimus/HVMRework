local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.equality_arena.top_tab_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "season_top_tab"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/equality_arena/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.element_layout = "ui/equality_arena/top_player_cell.layout"
end

L4_1._init = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["eq_arena.season_top.desc"]
  L1_2.caption = L2_2
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.equality_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_season_top
  L3_2 = A0_2.season_id
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in equality arena daily top"
    L5_2 = L2_2.error
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L4_1.get_top = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_season_rewards
  L4_2 = A0_2.season_id
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L4_1.get_rewards = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.equality_arena_season_top
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.top100
  L4_2 = L2_2.top_excerpt
  return L3_2, L4_2
end

L4_1.parse_top_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "equality_arena"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L3_2 - L1_2
  return L4_2
end

L4_1.get_lost_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["eq_arena.season_top_timer_popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.on_timer_panel_MouseButtonClick = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.eq_arena_settings
  L1_2 = L1_2.season_top_reward_places
  L2_2 = L3_1.eq_arena_seasons
  L2_2 = L2_2.by_id
  L3_2 = A0_2.season_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.top_rewards
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = nil
  ::lbl_13::
  if L3_2 then
    L4_2 = L3_2.list
    L5_2 = L3_2.list
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.place_to
    if L5_2 then
      L5_2 = L4_2.place_to
      if L1_2 > L5_2 then
        L1_2 = L4_2.place_to
    end
    else
      L5_2 = L4_2.place_from
      if L5_2 then
        L5_2 = L4_2.place_from
        if L1_2 > L5_2 then
          L1_2 = L4_2.place_from
        end
      end
    end
  end
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = 100
  L6_2 = L1_2
  return L4_2(L5_2, L6_2)
end

L4_1.get_rewards_places = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = ""
  return L2_2
end

L4_1.get_fake_descr = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.season_rating_title"]
  return L1_2
end

L4_1.get_rating_caption = L5_1

function L5_1(A0_2, A1_2, A2_2)
end

L4_1.resize_rating = L5_1
return L4_1
