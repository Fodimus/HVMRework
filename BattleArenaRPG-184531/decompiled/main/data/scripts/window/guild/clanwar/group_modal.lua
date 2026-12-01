local L0_249368 = require, "utils.common"
local L0_249368, L1_249369 = L0_249368("utils.common"), "utils.common"
L1_249369 = require
local L1_249369, L2_249370 = L1_249369("ui.tab_bar"), "ui.tab_bar"
L2_249370 = require
local L2_249370, L3_249371 = L2_249370("window.guild.clanwar.top_tab"), "window.guild.clanwar.top_tab"
L3_249371 = require
local L3_249371, L4_249372 = L3_249371("window.guild.clanwar.donate_shop_tab"), "window.guild.clanwar.donate_shop_tab"
L4_249372 = require
local L4_249372, L5_249373 = L4_249372("client.context"), "client.context"
L5_249373 = require
local L5_249373, L6_249374 = L5_249373("ui.notification_popup"), "ui.notification_popup"
L6_249374 = require
local L6_249374, L7_249375 = L6_249374("utils.time"), "utils.time"
L7_249375 = require
local L7_249375, L8_249376 = L7_249375("ui.modal_base"), "ui.modal_base"
L8_249376 = require
local L8_249376, L9_249377 = L8_249376("window.vip.vip_shop_modal"), "window.vip.vip_shop_modal"
L9_249377 = require
local L9_249377, L10_249378 = L9_249377("ui.utils"), "ui.utils"
L10_249378 = require
local L10_249378, L11_249379 = L10_249378("window.challenge.all_rewards_popup"), "window.challenge.all_rewards_popup"
L11_249379 = require
local L11_249379, L12_249380 = L11_249379("model.constants"), "model.constants"
L12_249380 = require
L12_249380 = L12_249380("window.guild.clanwar.trophy_road")
local L13_249381 = L0_249368.class, L7_249375
local L13_249381, L14_249382 = L13_249381(L7_249375), L7_249375
L13_249381.name = "clanwar_modal"

function L14_249382(A0_249383, A1_249384, A2_249385)
  local L3_249386 = L13_249381.baseclass._init, A0_249383
  L3_249386(A0_249383)
  A0_249383.layout = "ui/guild/clanwar/group_window.layout"
  L3_249386 = {}
  L3_249386.top = L2_249370(A0_249383)
  local L4_249387 = L3_249371, A0_249383
  local L4_249387, L5_249388 = L4_249387(A0_249383), A0_249383
  L3_249386.donate_shop = L4_249387
  A0_249383.tabs = L3_249386
  A0_249383._time = 0
  A0_249383._guild = A2_249385
  A0_249383.active_tab_name = A1_249384
end

L13_249381._init = L14_249382

function L14_249382(A0_249389)
  local L1_249390
  L1_249390 = L4_249372.instance
  L1_249390 = L1_249390.clanwar
  local L2_249391 = L1_249390:action_update()
  A0_249389.season_def = L2_249391.current_season
  if not L2_249391.active then
    A0_249389:close()
    local L3_249392 = A0_249389.close
    return
  end
  L3_249392 = A0_249389.active_tab_name
  L3_249392 = L3_249392 or "top"
  if L2_249391.state ~= L11_249379.clanwar_state.battle then
    L3_249392 = "donate_shop"
  end
  L13_249381.baseclass.on_show(A0_249389)
  A0_249389.all_rewards_popup = L10_249378(A0_249389.root, A0_249389)
  local L7_249395 = L1_249369, A0_249389, "tabs_panel", A0_249389.tabs, L3_249392
  local L7_249395, L8_249396 = L7_249395(A0_249389, "tabs_panel", A0_249389.tabs, L3_249392), A0_249389
  A0_249389.tab_bar = L7_249395
  L8_249396 = A0_249389
  L7_249395 = A0_249389.update_dots
  L7_249395(L8_249396)
  L8_249396 = A0_249389
  L7_249395 = A0_249389.update_timer
  L7_249395(L8_249396)
  L7_249395 = L12_249380
  L8_249396 = A0_249389.root
  L7_249395 = L7_249395(L8_249396, A0_249389)
  A0_249389.trophy_road = L7_249395
  L7_249395 = A0_249389.trophy_road
  L8_249396 = L7_249395
  L7_249395 = L7_249395.update_visual
  L7_249395(L8_249396)
  L8_249396 = A0_249389
  L7_249395 = A0_249389.send_open_stat
  L7_249395(L8_249396)
end

L13_249381.on_show = L14_249382

function L14_249382(A0_249397)
  if A0_249397.tab_bar then
    A0_249397.tab_bar:update_notifications()
    local L2_249398 = A0_249397.tab_bar.update_notifications
  end
end

L13_249381.update_dots = L14_249382

function L14_249382(A0_249399)
  if A0_249399.popup then
    A0_249399.popup:close()
  end
  if A0_249399.trophy_road then
    A0_249399.trophy_road:on_close()
  end
  if A0_249399.error_msg_popup then
    A0_249399.error_msg_popup:close()
  end
  if A0_249399.all_rewards_popup then
    A0_249399.all_rewards_popup:close()
  end
  A0_249399.tab_bar:on_close()
  local L1_249400 = L13_249381.baseclass.on_close, A0_249399
  L1_249400(A0_249399)
  local L2_249401 = A0_249399
end

L13_249381.on_close = L14_249382

function L14_249382(A0_249402)
  L13_249381.baseclass.on_show_modal(A0_249402)
  A0_249402.trophy_road:on_show_modal()
  local L1_249403 = A0_249402.tab_bar:get_current_tab()
  if L1_249403 and L1_249403.on_show_modal then
    L1_249403:on_show_modal()
    local L2_249404, L3_249405 = L1_249403.on_show_modal, L1_249403
  end
end

L13_249381.on_show_modal = L14_249382

function L14_249382(A0_249406, A1_249407)
  L13_249381.baseclass.process_events(A0_249406, A1_249407)
  A0_249406:update_dots()
  local L2_249408 = A0_249406.tab_bar:get_current_tab()
  if L2_249408 and L2_249408.process_events then
    local L3_249409, L4_249410 = L2_249408.process_events, L2_249408, A1_249407
    L3_249409(L4_249410, A1_249407)
    local L5_249411 = A1_249407
  end
end

L13_249381.process_events = L14_249382

function L14_249382(A0_249412)
  local L4_249416 = L4_249372.instance.clanwar
  L4_249416 = L4_249416.action_update
  L4_249416 = L4_249416(L4_249416)
  local L2_249414, L3_249415 = L4_249372.instance:server_time(), L4_249372.instance
  L3_249415 = L4_249416.next_state
  L3_249415 = L3_249415 or 0
  if 0 < L3_249415 - L2_249414 then
    A0_249412.root:findWidget("timer").caption = L6_249374.timediff_tostring(L3_249415 - L2_249414)
  else
    local L5_249417, L6_249418 = L3_249415 - L2_249414, A0_249412.root.findWidget, A0_249412.root, "timer"
    local L6_249418, L7_249419 = L6_249418(A0_249412.root, "timer"), A0_249412.root
    L7_249419 = TRSTR
    L7_249419 = L7_249419["tournament.finished"]
    L6_249418.caption = L7_249419
  end
end

L13_249381.update_timer = L14_249382

function L14_249382(A0_249420, A1_249421)
  L13_249381.baseclass.update(A0_249420, A1_249421)
  local L4_249424 = L13_249381.baseclass.update
  L4_249424 = A0_249420._need_close
  if L4_249424 then
    L4_249424 = A0_249420.is_lock
    if not L4_249424 then
      A0_249420._need_close = nil
      L4_249424 = A0_249420.close
      L4_249424(A0_249420)
      return
    end
  end
  L4_249424 = A0_249420._time
  L4_249424 = L4_249424 + A1_249421
  A0_249420._time = L4_249424
  L4_249424 = A0_249420._time
  if 1 < L4_249424 then
    L4_249424 = A0_249420._time
    L4_249424 = L4_249424 - 1
    A0_249420._time = L4_249424
    L4_249424 = A0_249420.update_timer
    L4_249424(A0_249420)
    L4_249424 = L4_249372.instance
    L4_249424 = L4_249424.server_time
    local L4_249424, L3_249423 = L4_249424(L4_249424), L4_249424
    L3_249423 = A0_249420.season_def
    if L3_249423 then
      L3_249423 = A0_249420.season_def
      L3_249423 = L3_249423.to
      if L4_249424 > L3_249423 then
        A0_249420._need_close = true
      end
    end
  end
end

L13_249381.update = L14_249382

function L14_249382(A0_249425, A1_249426)
  if not A0_249425.error_msg_popup then
    local L2_249427 = L5_249373, MyGUI
    local L7_249432 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", A0_249425.root)
    L7_249432 = L7_249432[1]
    L2_249427 = L2_249427(L7_249432)
    A0_249425.error_msg_popup = L2_249427
  end
  L2_249427 = {
    L7_249432,
    application.size.height / 2
  }
  L7_249432 = application
  L7_249432 = L7_249432.size
  L7_249432 = L7_249432.width
  L7_249432 = L7_249432 / 2
  L2_249427.center = true
  L7_249432 = A0_249425.error_msg_popup
  L7_249432 = L7_249432.show
  local L4_249429 = L7_249432, L2_249427
  local L5_249430 = L2_249427, A1_249426
  L7_249432(L4_249429, L5_249430, A1_249426)
  local L6_249431 = A1_249426
end

L13_249381.show_error_msg = L14_249382

function L14_249382(A0_249433, A1_249434)
  if not L4_249372.instance.clanwar:can_join() then
    A0_249433:show_popup(A1_249434, TRSTR["clanwar.wrong_attack.no_join"])
    local L5_249438 = A0_249433.show_popup
    return
  end
  L5_249438 = require
  L5_249438 = L5_249438("window.choose_pass.choose_clanwar_pass_modal")
  L5_249438 = L5_249438()
  local L3_249436, L4_249437 = A0_249433.start_thread, A0_249433, function()
    L2_249435:show()
    L2_249435:wait_close()
    if L2_249435.accepted then
      A0_249433:update_dots()
      local L0_249439, L1_249440 = A0_249433.update_dots, A0_249433
    end
  end
  L3_249436(L4_249437, function()
    L2_249435:show()
    L2_249435:wait_close()
    if L2_249435.accepted then
      A0_249433:update_dots()
      local L0_249439, L1_249440 = A0_249433.update_dots, A0_249433
    end
  end)
end

L13_249381.show_pass_window = L14_249382

function L14_249382(A0_249441, A1_249442)
  A0_249441:show_pass_window(A1_249442)
  local L4_249443 = A0_249441.show_pass_window
end

L13_249381.on_pass_bnt_MouseButtonClick = L14_249382

function L14_249382(A0_249444, A1_249445)
  A0_249444:show_pass_window(A1_249445)
  local L4_249446 = A0_249444.show_pass_window
end

L13_249381.on_reward_MouseButtonClick = L14_249382

function L14_249382(A0_249447, A1_249448, A2_249449)
  if not A0_249447.popup then
    local L7_249454 = L5_249373, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_249447.root
    local L8_249455 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_249447.root)
    L8_249455 = L8_249455[1]
    L7_249454 = L7_249454(L8_249455)
    A0_249447.popup = L7_249454
  end
  L7_249454 = A0_249447.popup
  L8_249455 = L7_249454
  L7_249454 = L7_249454.show_on_widget
  local L5_249452 = A1_249448, A2_249449
  L7_249454(L8_249455, L5_249452, A2_249449)
  local L6_249453 = A2_249449
end

L13_249381.show_popup = L14_249382

function L14_249382(A0_249456, A1_249457)
  local L2_249458, L3_249459 = L4_249372.instance.clanwar:action_update(), L4_249372.instance.clanwar
  L3_249459 = nil
  if L2_249458.state == L11_249379.clanwar_state.prepare then
    L3_249459 = TRSTR["clanwar.wnd.defenders.alert_timer"]
  elseif L2_249458.state == L11_249379.clanwar_state.group_search then
    L3_249459 = TRSTR["guild_boss.gathered.wait"]
  elseif L2_249458.state == L11_249379.clanwar_state.battle then
    L3_249459 = TRSTR["clanwar.state_battle"]
  end
  if L3_249459 then
    local L4_249460, L5_249461 = A0_249456.show_popup, A0_249456, A1_249457
    local L6_249462 = A1_249457, L3_249459
    L4_249460(L5_249461, L6_249462, L3_249459)
    local L7_249463 = L3_249459
  end
end

L13_249381.on_timer_panel_MouseButtonClick = L14_249382

function L14_249382(A0_249464, A1_249465, A2_249466)
  A0_249464:lock()
  local L3_249467 = A0_249464.lock
  L3_249467 = L8_249376.purchas_item_select
  local L6_249469 = A1_249465, A0_249464, A2_249466, true
  local L3_249467, L7_249470 = L3_249467(L6_249469, A0_249464, A2_249466, true), A0_249464
  L7_249470 = A0_249464
  L6_249469 = A0_249464.unlock
  L6_249469(L7_249470)
  return L3_249467
end

L13_249381.purchase_pack = L14_249382

function L14_249382(A0_249471)
  local L1_249472
  A0_249471.is_lock = true
end

L13_249381.lock = L14_249382

function L14_249382(A0_249473)
  local L1_249474
  A0_249473.is_lock = nil
end

L13_249381.unlock = L14_249382

function L14_249382(A0_249475, A1_249476)
  local L2_249477
  if A1_249476 then
    L2_249477 = A1_249476.data
    L2_249477 = L2_249477.name
    if L2_249477 == "clanwar_top_tab" then
      L2_249477 = A0_249475.is_lock
      if not L2_249477 then
        L2_249477 = L4_249372.instance
        L2_249477 = L2_249477.clanwar
        local L3_249478 = L2_249477:action_update()
        if L3_249478.state ~= L11_249379.clanwar_state.battle then
          local L4_249479, L5_249480 = A0_249475.show_popup, A0_249475, A1_249476.button
          local L6_249481 = A1_249476.button, TRSTR
          L4_249479(L5_249480, L6_249481, TRSTR["clanwar.top_tab.disabled.hint"])
          local L7_249482 = TRSTR["clanwar.top_tab.disabled.hint"]
          L4_249479 = false
          return L4_249479
        end
        L4_249479 = true
        return L4_249479
      end
    end
  end
  L2_249477 = A0_249475.is_lock
  L2_249477 = not L2_249477
  return L2_249477
end

L13_249381.on_tab_click = L14_249382

function L14_249382(A0_249483, A1_249484, A2_249485, A3_249486, A4_249487, A5_249488)
  local L6_249489 = A1_249484.findWidget, A1_249484, "gems_lable"
  L6_249489 = L6_249489(A1_249484, "gems_lable")
  if 0 < A3_249486 and L6_249489 then
    L9_249377.drop_rewards_widget(L6_249489, A2_249485)
  end
  if A5_249488.drop_clanwar_perk and 0 < #A5_249488.drop_clanwar_perk then
    L4_249372.instance.checkers_queue:lock()
    local L7_249490 = L4_249372.instance.checkers_queue.lock
    L7_249490 = require
    L7_249490 = L7_249490("window.guild.clanwar.random_perk_modal")
    local L8_249491 = L7_249490, A5_249488.drop_clanwar_perk
    L8_249491 = L8_249491(A5_249488.drop_clanwar_perk, A2_249485)
    L8_249491:show()
    L8_249491:wait_close()
    L4_249372.instance.checkers_queue:unlock()
    local L9_249492, L10_249493 = L4_249372.instance.checkers_queue.unlock, L4_249372.instance.checkers_queue
  end
end

L13_249381.drop_rewards = L14_249382

function L14_249382(A0_249494)
  local L1_249495
  L1_249495 = {
    "mechanics_enter"
  }
  L1_249495.k1 = "clanwar"
  local L2_249496, L3_249497 = application.stat.send_event, application.stat, "window"
  local L4_249498 = "window", L1_249495
  L2_249496(L3_249497, L4_249498, L1_249495)
  local L5_249499 = L1_249495
end

L13_249381.send_open_stat = L14_249382

function L14_249382()
  local L0_249500, L1_249501 = L4_249372.instance:server_time(), L4_249372.instance
  L1_249501 = L4_249372.instance
  L1_249501 = L1_249501.model
  L1_249501 = L1_249501.clanwar_road
  local L2_249502, L3_249503 = L1_249501.has_avail_trophy_reward, L1_249501, L0_249500
  do return L2_249502(L3_249503, L0_249500) end
  local L4_249504 = L0_249500
end

L13_249381.need_notification = L14_249382
return L13_249381
