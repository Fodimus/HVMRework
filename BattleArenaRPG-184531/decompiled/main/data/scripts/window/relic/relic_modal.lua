local L0_280592 = require, "utils.common"
local L0_280592, L1_280593 = L0_280592("utils.common"), "utils.common"
L1_280593 = require
local L1_280593, L2_280594 = L1_280593("window.relic.craft_tab"), "window.relic.craft_tab"
L2_280594 = require
local L2_280594, L3_280595 = L2_280594("window.relic.shop_tab"), "window.relic.shop_tab"
L3_280595 = require
local L3_280595, L4_280596 = L3_280595("ui.tab_bar"), "ui.tab_bar"
L4_280596 = require
L4_280596 = L4_280596("ui.modal_base")
local L5_280597 = L0_280592.class, L4_280596
local L5_280597, L6_280598 = L5_280597(L4_280596), L4_280596
L5_280597.name = "relic_modal"

function L6_280598(A0_280599, A1_280600)
  local L2_280601 = L5_280597.baseclass._init, A0_280599
  L2_280601(A0_280599, "relic")
  A0_280599.active_tab = A1_280600
  A0_280599.layout = "ui/relic/relic_window.layout"
  L2_280601 = {}
  L2_280601.craft = L1_280593(A0_280599)
  local L3_280602 = L2_280594, A0_280599
  local L3_280602, L4_280603 = L3_280602(A0_280599), A0_280599
  L2_280601.shop = L3_280602
  A0_280599.tabs = L2_280601
end

L5_280597._init = L6_280598

function L6_280598(A0_280604)
  local L1_280605
  L1_280605 = A0_280604.active_tab
  L1_280605 = L1_280605 or "craft"
  L5_280597.baseclass.on_show(A0_280604)
  local L4_280608 = L3_280595, A0_280604, "tabs_panel", A0_280604.tabs
  local L5_280609 = A0_280604, "tabs_panel", A0_280604.tabs, L1_280605
  local L4_280608, L6_280610 = L4_280608(L5_280609, "tabs_panel", A0_280604.tabs, L1_280605), "tabs_panel"
  A0_280604.tab_bar = L4_280608
  L5_280609 = A0_280604
  L4_280608 = A0_280604.update_dots
  L4_280608(L5_280609)
end

L5_280597.on_show = L6_280598

function L6_280598(A0_280611)
  L5_280597.baseclass.on_show_modal()
  local L1_280612 = A0_280611.tab_bar:get_current_tab()
  if L1_280612 and L1_280612.on_show_modal then
    L1_280612:on_show_modal()
    local L2_280613, L3_280614 = L1_280612.on_show_modal, L1_280612
  end
end

L5_280597.on_show_modal = L6_280598

function L6_280598(A0_280615, ...)
  if A0_280615.currency_popup then
    A0_280615.currency_popup:close()
  end
  local L3_280618 = A0_280615.tab_bar:get_current_tab(), A0_280615.tab_bar and A0_280615.tab_bar:get_current_tab() and A0_280615.tab_bar:get_current_tab().on_close and A0_280615.tab_bar:get_current_tab():on_close()
  L3_280618 = L5_280597.baseclass
  L3_280618 = L3_280618.on_close
  L3_280618(A0_280615)
  local L2_280617 = A0_280615
end

L5_280597.on_close = L6_280598

function L6_280598(A0_280619)
  if A0_280619.tab_bar then
    A0_280619.tab_bar:update_notifications()
    local L2_280620 = A0_280619.tab_bar.update_notifications
  end
end

L5_280597.update_dots = L6_280598

function L6_280598(A0_280621, A1_280622)
  L5_280597.baseclass.update(A0_280621, A1_280622)
  if A0_280621.tab_bar then
    local L3_280623 = A0_280621.tab_bar:get_current_tab().update, A0_280621.tab_bar:get_current_tab(), A1_280622
    L3_280623(A0_280621.tab_bar:get_current_tab(), A1_280622)
    local L4_280624 = A0_280621.tab_bar:get_current_tab()
  end
end

L5_280597.update = L6_280598

function L6_280598(A0_280625, A1_280626)
  local L2_280627 = A0_280625.tab_bar:get_current_tab()
  if L2_280627 and L2_280627.process_events then
    local L3_280628, L4_280629 = L2_280627.process_events, L2_280627, A1_280626
    L3_280628(L4_280629, A1_280626)
    local L5_280630 = A1_280626
  end
end

L5_280597.process_events = L6_280598
return L5_280597
