local L0_243617 = require, "utils.common"
local L0_243617, L1_243618 = L0_243617("utils.common"), "utils.common"
L1_243618 = require
local L1_243618, L2_243619 = L1_243618("ui.tab_bar"), "ui.tab_bar"
L2_243619 = require
local L2_243619, L3_243620 = L2_243619("client.context"), "client.context"
L3_243620 = require
local L3_243620, L4_243621 = L3_243620("ui.notification_popup"), "ui.notification_popup"
L4_243621 = require
local L4_243621, L5_243622 = L4_243621("ui.modal_base"), "ui.modal_base"
L5_243622 = require
local L5_243622, L6_243623 = L5_243622("window.season_battle.reward_popup"), "window.season_battle.reward_popup"
L6_243623 = require
local L6_243623, L7_243624 = L6_243623("model.defs"), "model.defs"
L7_243624 = require
local L7_243624, L8_243625 = L7_243624("window.equality_arena.daily_top_tab"), "window.equality_arena.daily_top_tab"
L8_243625 = require
local L8_243625, L9_243626 = L8_243625("window.equality_arena.season_top_tab"), "window.equality_arena.season_top_tab"
L9_243626 = require
L9_243626 = L9_243626("window.actions.event_sale.relic_rnd_reward_popup")
local L10_243627 = L0_243617.class, L4_243621
local L10_243627, L11_243628 = L10_243627(L4_243621), L4_243621
L10_243627.name = "eq_arena_top_modal"

function L11_243628(A0_243629, A1_243630)
  local L2_243631 = L10_243627.baseclass._init, A0_243629
  L2_243631(A0_243629)
  A0_243629.layout = "ui/equality_arena/top_window.layout"
  L2_243631 = {}
  L2_243631.daily_top = L7_243624(A0_243629)
  local L3_243632 = L8_243625, A0_243629
  local L3_243632, L4_243633 = L3_243632(A0_243629), A0_243629
  L2_243631.season_top = L3_243632
  A0_243629.tabs = L2_243631
  A0_243629._time = 0
  A0_243629.active_tab_name = A1_243630
end

L10_243627._init = L11_243628

function L11_243628(A0_243634)
  local L1_243635, L2_243636
  L1_243635 = L2_243619.instance
  L2_243636 = L1_243635.model
  L2_243636 = L2_243636.equality_arena
  local L3_243637, L4_243638 = L2_243636:get_active_season()
  if not L3_243637 then
    L3_243637 = L2_243636.state.last_season_id
    L4_243638 = L6_243623.eq_arena_seasons.by_id[L3_243637]
  end
  if not L4_243638 then
    A0_243634:close()
    local L5_243639 = A0_243634.close
    return
  end
  A0_243634.season_id = L3_243637
  A0_243634.season_def = L4_243638
  L5_243639 = A0_243634.active_tab_name
  L5_243639 = L5_243639 or "daily_top"
  L10_243627.baseclass.on_show(A0_243634)
  local L10_243644 = L1_243618(A0_243634, "tabs_panel", A0_243634.tabs, L5_243639)
  A0_243634.tab_bar = L10_243644
  L10_243644 = L5_243622
  L10_243644 = L10_243644(A0_243634.root, "eq_arena")
  A0_243634.sb_popup = L10_243644
  L10_243644 = L9_243626
  local L10_243644, L9_243643 = L10_243644(A0_243634.root, A0_243634, "eq_arena"), A0_243634.root
  A0_243634.relic_rnd_reward_popup = L10_243644
  L9_243643 = A0_243634
  L10_243644 = A0_243634.update_dots
  L10_243644(L9_243643)
end

L10_243627.on_show = L11_243628

function L11_243628(A0_243645)
  if A0_243645.tab_bar then
    A0_243645.tab_bar:update_notifications()
    local L2_243646 = A0_243645.tab_bar.update_notifications
  end
end

L10_243627.update_dots = L11_243628

function L11_243628(A0_243647)
  if A0_243647.popup then
    A0_243647.popup:close()
  end
  if A0_243647.error_msg_popup then
    A0_243647.error_msg_popup:close()
  end
  A0_243647.sb_popup:close()
  A0_243647.relic_rnd_reward_popup:close()
  local L1_243648 = L10_243627.baseclass.on_close, A0_243647
  L1_243648(A0_243647)
  local L2_243649 = A0_243647
end

L10_243627.on_close = L11_243628

function L11_243628(A0_243650)
  L10_243627.baseclass.on_show_modal(A0_243650)
  local L2_243651 = L10_243627.baseclass.on_show_modal
end

L10_243627.on_show_modal = L11_243628

function L11_243628(A0_243652, A1_243653)
  L10_243627.baseclass.update(A0_243652, A1_243653)
  local L4_243655 = L10_243627.baseclass.update
  L4_243655 = A0_243652._need_close
  if L4_243655 then
    L4_243655 = A0_243652.is_lock
    if not L4_243655 then
      A0_243652._need_close = nil
      L4_243655 = A0_243652.close
      L4_243655(A0_243652)
      return
    end
  end
  L4_243655 = A0_243652._time
  L4_243655 = L4_243655 + A1_243653
  A0_243652._time = L4_243655
  L4_243655 = A0_243652._time
  if 1 < L4_243655 then
    L4_243655 = A0_243652._time
    L4_243655 = L4_243655 - 1
    A0_243652._time = L4_243655
    L4_243655 = A0_243652.update_timer
    L4_243655(A0_243652)
  end
end

L10_243627.update = L11_243628

function L11_243628(A0_243656)
  if not A0_243656.tab_bar then
    return
  end
  local L1_243657 = A0_243656.tab_bar:get_current_tab()
  if L1_243657 and L1_243657.update_timer then
    L1_243657:update_timer()
    local L2_243658, L3_243659 = L1_243657.update_timer, L1_243657
  end
end

L10_243627.update_timer = L11_243628

function L11_243628(A0_243660, A1_243661)
  if not A0_243660.error_msg_popup then
    local L2_243662 = L3_243620, MyGUI
    local L7_243667 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", A0_243660.root)
    L7_243667 = L7_243667[1]
    L2_243662 = L2_243662(L7_243667)
    A0_243660.error_msg_popup = L2_243662
  end
  L2_243662 = {
    L7_243667,
    application.size.height / 2
  }
  L7_243667 = application
  L7_243667 = L7_243667.size
  L7_243667 = L7_243667.width
  L7_243667 = L7_243667 / 2
  L2_243662.center = true
  L7_243667 = A0_243660.error_msg_popup
  L7_243667 = L7_243667.show
  local L4_243664 = L7_243667, L2_243662
  local L5_243665 = L2_243662, A1_243661
  L7_243667(L4_243664, L5_243665, A1_243661)
  local L6_243666 = A1_243661
end

L10_243627.show_error_msg = L11_243628

function L11_243628(A0_243668, A1_243669)
  local L3_243670, L4_243671 = require("window.choose_pass.choose_eq_arena_pass_modal")(), require("window.choose_pass.choose_eq_arena_pass_modal")():show()
end

L10_243627.show_pass_window = L11_243628

function L11_243628(A0_243672, A1_243673)
  A0_243672:show_pass_window(A1_243673)
  local L4_243674 = A0_243672.show_pass_window
end

L10_243627.on_pass_bnt_MouseButtonClick = L11_243628

function L11_243628(A0_243675, A1_243676)
  A0_243675:show_pass_window(A1_243676)
  local L4_243677 = A0_243675.show_pass_window
end

L10_243627.on_reward_MouseButtonClick = L11_243628

function L11_243628(A0_243678, A1_243679, A2_243680)
  if not A0_243678.popup then
    local L7_243685 = L3_243620, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_243678.root
    local L8_243686 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_243678.root)
    L8_243686 = L8_243686[1]
    L7_243685 = L7_243685(L8_243686)
    A0_243678.popup = L7_243685
  end
  L7_243685 = A0_243678.popup
  L8_243686 = L7_243685
  L7_243685 = L7_243685.show_on_widget
  local L5_243683 = A1_243679, A2_243680
  L7_243685(L8_243686, L5_243683, A2_243680)
  local L6_243684 = A2_243680
end

L10_243627.show_popup = L11_243628
return L10_243627
