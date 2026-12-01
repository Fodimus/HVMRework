local L0_242438 = require, "utils.common"
local L0_242438, L1_242439 = L0_242438("utils.common"), "utils.common"
L1_242439 = require
local L1_242439, L2_242440 = L1_242439("ui.tab_bar"), "ui.tab_bar"
L2_242440 = require
local L2_242440, L3_242441 = L2_242440("client.context"), "client.context"
L3_242441 = require
local L3_242441, L4_242442 = L3_242441("ui.notification_popup"), "ui.notification_popup"
L4_242442 = require
local L4_242442, L5_242443 = L4_242442("utils.time"), "utils.time"
L5_242443 = require
local L5_242443, L6_242444 = L5_242443("ui.modal_base"), "ui.modal_base"
L6_242444 = require
local L6_242444, L7_242445 = L6_242444("window.equality_arena.wnd_trophy_road"), "window.equality_arena.wnd_trophy_road"
L7_242445 = require
local L7_242445, L8_242446 = L7_242445("window.equality_arena.map_tab"), "window.equality_arena.map_tab"
L8_242446 = require
local L8_242446, L9_242447 = L8_242446("window.equality_arena.rules_tab"), "window.equality_arena.rules_tab"
L9_242447 = require
L9_242447 = L9_242447("window.season_battle.reward_popup")
local L10_242448 = L0_242438.class, L5_242443
local L10_242448, L11_242449 = L10_242448(L5_242443), L5_242443
L10_242448.name = "eq_arena_modal"

function L11_242449(A0_242450, A1_242451)
  local L2_242452 = L10_242448.baseclass._init, A0_242450
  L2_242452(A0_242450)
  A0_242450.layout = "ui/equality_arena/general_window.layout"
  L2_242452 = {}
  L2_242452.map = L7_242445(A0_242450)
  local L3_242453 = L8_242446, A0_242450
  local L3_242453, L4_242454 = L3_242453(A0_242450), A0_242450
  L2_242452.rules = L3_242453
  A0_242450.tabs = L2_242452
  A0_242450._time = 1
  A0_242450.active_tab_name = A1_242451
end

L10_242448._init = L11_242449

function L11_242449(A0_242455)
  local L1_242456 = L2_242440.instance:server_time()
  local L2_242457 = L2_242440.instance.model.actions.get, L2_242440.instance.model.actions, "equality_arena"
  L2_242457 = L2_242457(L2_242440.instance.model.actions, "equality_arena", L1_242456)
  if not L2_242457.active then
    A0_242455:close()
    local L3_242458 = A0_242455.close
    return
  end
  L3_242458 = A0_242455.active_tab_name
  L3_242458 = L3_242458 or "map"
  L10_242448.baseclass.on_show(A0_242455)
  local L7_242462 = L1_242439, A0_242455, "tabs_panel", A0_242455.tabs, L3_242458
  local L7_242462, L8_242463 = L7_242462(A0_242455, "tabs_panel", A0_242455.tabs, L3_242458), A0_242455
  A0_242455.tab_bar = L7_242462
  L7_242462 = L9_242447
  L8_242463 = A0_242455.root
  L7_242462 = L7_242462(L8_242463, "eq_arena")
  A0_242455.sb_popup = L7_242462
  L7_242462 = L6_242444
  L8_242463 = A0_242455.root
  L7_242462 = L7_242462(L8_242463, A0_242455)
  A0_242455.trophy_road = L7_242462
  L7_242462 = A0_242455.trophy_road
  L8_242463 = L7_242462
  L7_242462 = L7_242462.update_visual
  L7_242462(L8_242463)
  L8_242463 = A0_242455
  L7_242462 = A0_242455.update_dots
  L7_242462(L8_242463)
end

L10_242448.on_show = L11_242449

function L11_242449(A0_242464)
  if A0_242464.tab_bar then
    A0_242464.tab_bar:update_notifications()
    local L2_242465 = A0_242464.tab_bar.update_notifications
  end
end

L10_242448.update_dots = L11_242449

function L11_242449(A0_242466)
  if A0_242466.popup then
    A0_242466.popup:close()
  end
  if A0_242466.trophy_road then
    A0_242466.trophy_road:on_close()
  end
  if A0_242466.error_msg_popup then
    A0_242466.error_msg_popup:close()
  end
  if A0_242466.sb_popup then
    A0_242466.sb_popup:close()
  end
  if A0_242466.tab_bar then
    A0_242466.tab_bar:on_close()
  end
  local L1_242467 = L10_242448.baseclass.on_close, A0_242466
  L1_242467(A0_242466)
  local L2_242468 = A0_242466
end

L10_242448.on_close = L11_242449

function L11_242449(A0_242469)
  L10_242448.baseclass.on_show_modal(A0_242469)
  if A0_242469.trophy_road then
    A0_242469.trophy_road:update_visual()
    local L2_242470 = A0_242469.trophy_road.update_visual
  end
end

L10_242448.on_show_modal = L11_242449

function L11_242449(A0_242471, A1_242472)
  L10_242448.baseclass.process_events(A0_242471, A1_242472)
  local L4_242474 = L10_242448.baseclass.process_events
  L4_242474 = A0_242471.update_dots
  L4_242474(A0_242471)
end

L10_242448.process_events = L11_242449

function L11_242449(A0_242475)
  local L1_242476 = L2_242440.instance:server_time()
  local L2_242477, L3_242478 = L2_242440.instance.model.actions.get, L2_242440.instance.model.actions, "equality_arena"
  local L4_242479 = "equality_arena", L1_242476
  L2_242477 = L2_242477(L3_242478, L4_242479, L1_242476)
  L3_242478 = L2_242477.end_at
  L3_242478 = L3_242478 or 0
  L4_242479 = L3_242478 - L1_242476
  if 0 < L4_242479 then
    A0_242475.root:findWidget("timer").caption = L4_242442.timediff_tostring(L4_242479)
  else
    local L5_242480, L6_242481 = A0_242475.root.findWidget, A0_242475.root, "timer"
    local L5_242480, L7_242482 = L5_242480(L6_242481, "timer"), "timer"
    L6_242481 = TRSTR
    L6_242481 = L6_242481["tournament.finished"]
    L5_242480.caption = L6_242481
    A0_242475._need_close = true
  end
end

L10_242448.update_timer = L11_242449

function L11_242449(A0_242483, A1_242484)
  L10_242448.baseclass.update(A0_242483, A1_242484)
  local L4_242486 = L10_242448.baseclass.update
  L4_242486 = A0_242483._need_close
  if L4_242486 then
    L4_242486 = A0_242483.is_lock
    if not L4_242486 then
      A0_242483._need_close = nil
      L4_242486 = A0_242483.close
      L4_242486(A0_242483)
      return
    end
  end
  L4_242486 = A0_242483._time
  L4_242486 = L4_242486 + A1_242484
  A0_242483._time = L4_242486
  L4_242486 = A0_242483._time
  if 1 < L4_242486 then
    L4_242486 = A0_242483._time
    L4_242486 = L4_242486 - 1
    A0_242483._time = L4_242486
    L4_242486 = A0_242483.update_timer
    L4_242486(A0_242483)
  end
end

L10_242448.update = L11_242449

function L11_242449(A0_242487, A1_242488)
  local L2_242489, L3_242490, L4_242491 = A0_242487.start_thread, A0_242487, function()
    A0_242487.is_lock = true
    local L0_242492 = require("window.choose_pass.choose_eq_arena_pass_modal")()
    L0_242492:show()
    L0_242492:wait_close()
    local L1_242493, L2_242494 = L0_242492.wait_close, L0_242492
    A0_242487.is_lock = nil
  end
  L2_242489(L3_242490, L4_242491)
end

L10_242448.show_pass_window = L11_242449

function L11_242449(A0_242495, A1_242496)
  A0_242495:show_pass_window(A1_242496)
  local L4_242497 = A0_242495.show_pass_window
end

L10_242448.on_pass_bnt_MouseButtonClick = L11_242449

function L11_242449(A0_242498, A1_242499)
  A0_242498:show_pass_window(A1_242499)
  local L4_242500 = A0_242498.show_pass_window
end

L10_242448.on_reward_MouseButtonClick = L11_242449

function L11_242449(A0_242501, A1_242502, A2_242503)
  if not A0_242501.popup then
    local L7_242508 = L3_242441, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_242501.root
    local L8_242509 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_242501.root)
    L8_242509 = L8_242509[1]
    L7_242508 = L7_242508(L8_242509)
    A0_242501.popup = L7_242508
  end
  L7_242508 = A0_242501.popup
  L8_242509 = L7_242508
  L7_242508 = L7_242508.show_on_widget
  local L5_242506 = A1_242502, A2_242503
  L7_242508(L8_242509, L5_242506, A2_242503)
  local L6_242507 = A2_242503
end

L10_242448.show_popup = L11_242449

function L11_242449(A0_242510)
  local L1_242511, L2_242512 = A0_242510.root.findWidget, A0_242510.root, "trophy"
  local L1_242511, L3_242513 = L1_242511(L2_242512, "trophy"), "trophy"
  L1_242511.visible = true
end

L10_242448.show_trophy_road = L11_242449

function L11_242449(A0_242514)
  local L1_242515, L2_242516 = A0_242514.root.findWidget, A0_242514.root, "trophy"
  local L1_242515, L3_242517 = L1_242515(L2_242516, "trophy"), "trophy"
  L1_242515.visible = false
end

L10_242448.hide_trophy_road = L11_242449

function L11_242449(A0_242518, A1_242519)
  if not A0_242518.error_msg_popup then
    local L2_242520 = L3_242441, MyGUI
    local L7_242525 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", A0_242518.root)
    L7_242525 = L7_242525[1]
    L2_242520 = L2_242520(L7_242525)
    A0_242518.error_msg_popup = L2_242520
  end
  L2_242520 = {
    L7_242525,
    application.size.height / 2
  }
  L7_242525 = application
  L7_242525 = L7_242525.size
  L7_242525 = L7_242525.width
  L7_242525 = L7_242525 / 2
  L2_242520.center = true
  L7_242525 = A0_242518.error_msg_popup
  L7_242525 = L7_242525.show
  local L4_242522 = L7_242525, L2_242520
  local L5_242523 = L2_242520, A1_242519
  L7_242525(L4_242522, L5_242523, A1_242519)
  local L6_242524 = A1_242519
end

L10_242448.show_error_msg = L11_242449
return L10_242448
