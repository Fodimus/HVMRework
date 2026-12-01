local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.shared_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.actions.special_actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2._action = "titans_arena"
  A0_2._need_update = true
end

L7_1._init = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.update_visible_state
  L1_2(L2_2)
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_updated
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L7_1.update_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._action
  L1_2 = L3_1[L1_2]
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.end_at
    A0_2._next_update = L2_2
  else
    L2_2 = nil
    L3_2 = L1_2.last_finished_season
    if L3_2 then
      L3_2 = L5_1.titans_arena_seasons
      L3_2 = L3_2.by_id
      L4_2 = L1_2.last_finished_season
      L4_2 = L4_2.id
      L4_2 = L4_2 + 1
      L2_2 = L3_2[L4_2]
    end
    if L2_2 then
      L3_2 = L2_2.from
      if L3_2 then
        goto lbl_27
      end
    end
    L3_2 = nil
    ::lbl_27::
    A0_2._next_update = L3_2
  end
end

L7_1.update_visible_state = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._action
  L1_2 = L3_1[L1_2]
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L7_1.baseclass
    L2_2 = L2_2.on_click
    L3_2 = A0_2
    L2_2(L3_2)
  else
    L2_2 = TRSTR
    L2_2 = L2_2["titans_arena.available_soon"]
    L3_2 = A0_2._next_update
    if L3_2 then
      L3_2 = L2_1.instance
      L4_2 = L3_2
      L3_2 = L3_2.server_time
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._next_update
      L4_2 = L4_2 - L3_2
      if 0 <= L4_2 then
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["titans_pve.lock_text"]
        L8_2 = L6_1.timediff_tostring
        L9_2 = L4_2
        L8_2 = L8_2(L9_2)
        L6_2.time = L8_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L2_2 = L5_2
      end
    end
    L3_2 = L4_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["action.titans_arena.title"]
    L4_2.caption = L5_2
    L4_2.text = L2_2
    L4_2.sound = "tap_gui"
    L3_2(L4_2)
  end
end

L7_1.on_click = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.has_league_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  else
    L2_2 = L1_2.titans_arena
    L3_2 = L2_2
    L2_2 = L2_2.get_trophy_progress_data
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    if not (0 < L4_2) then
      L5_2 = L1_2.model
      L5_2 = L5_2.titans_arena
      L6_2 = L5_2
      L5_2 = L5_2.endless_bank_ready
      L8_2 = L1_2
      L7_2 = L1_2.server_time
      L7_2, L8_2 = L7_2(L8_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if not L5_2 then
        goto lbl_25
      end
    end
    L5_2 = true
    return L5_2
  end
  ::lbl_25::
  L2_2 = false
  return L2_2
end

L7_1.check_updated = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = A0_2._next_update
    if L2_2 >= L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_visual
      L3_2(L4_2)
    end
  end
end

L7_1.check_update_state = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = -60
  return L1_2, L2_2
end

L7_1.get_delayed_container_params = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.x = -80
  L1_2.y = -100
  L1_2.width = 180
  L1_2.height = 150
  return L1_2
end

L7_1.get_delay_rect = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = "Loop"
  L1_2[1] = L2_2
  return L1_2
end

L7_1.get_start_animations = L8_1
return L7_1
