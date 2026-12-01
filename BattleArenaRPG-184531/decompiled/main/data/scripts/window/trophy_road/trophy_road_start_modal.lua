local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "trophy_road_start_modal"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/trophy_road/start_modal.layout"
  A0_2.last_season_id = A1_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rating_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  L3_2 = TRSTR
  L3_2 = L3_2["trophy_road.start_modal.new_rating"]
  L4_2 = " "
  L5_2 = L2_2
  L6_2 = TRSTR
  L6_2 = L6_2.icon_sword
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L1_2.caption = L3_2
end

L5_1.set_texts = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_texts
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L2_2 = {}
  L3_2 = "trophy_road_season"
  L5_2 = L1_2
  L4_2 = L1_2.get_id
  L4_2 = L4_2(L5_2)
  L2_2.k1 = L4_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L4_2 = L4_2.rating
  L2_2.count = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "rating_reset"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.last_season_id
  if not L1_2 then
    return
  end
  L1_2 = L4_1.trophy_road_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.last_season_id
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.chest_id
    if L2_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L2_2 = L2_1.take_trophy_road_season_reward
  L3_2 = {}
  L4_2 = A0_2.last_season_id
  L3_2.season_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[take_trophy_road_season_reward] execute cmd failed"
    L4_2(L5_2)
  else
    L4_2 = L3_1.instance
    L5_2 = {}
    L6_2 = "trophy_road_season"
    L7_2 = A0_2.last_season_id
    L5_2.k1 = L7_2
    L7_2 = L4_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.pvp_arena
    L8_2 = L7_2
    L7_2 = L7_2.get_current_league
    L10_2 = L4_2
    L9_2 = L4_2.server_time
    L9_2, L10_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2.k2 = L7_2
    L5_2.type = "chest"
    L5_2.sub_type = "pair_chest"
    L7_2 = L1_2.chest_id
    L5_2.item = L7_2
    L5_2.count = 1
    L5_2[1] = L6_2
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.send_event
    L8_2 = "gain"
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L4_2 = ui_event_sound
  L5_2 = "tap_gui"
  L4_2(L5_2)
end

L5_1.take_reward = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_get_btn_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.take_reward
  L1_2(L2_2)
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_close = L6_1
return L5_1
