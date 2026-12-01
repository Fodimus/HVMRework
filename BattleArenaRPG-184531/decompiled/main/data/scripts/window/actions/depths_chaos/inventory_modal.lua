local L0_202348 = require, "utils.common"
local L0_202348, L1_202349 = L0_202348("utils.common"), "utils.common"
L1_202349 = require
local L1_202349, L2_202350 = L1_202349("ui.modal_base"), "ui.modal_base"
L2_202350 = require
L2_202350 = L2_202350("ui.tab_bar")
local L3_202351 = L0_202348.class, L1_202349
local L3_202351, L4_202352 = L3_202351(L1_202349), L1_202349
L3_202351.name = "depths_chaos_inventory"
L3_202351.parent_visible = true
L4_202352 = require
local L4_202352, L5_202353 = L4_202352("window.actions.depths_chaos.inventory_buffs_tab"), "window.actions.depths_chaos.inventory_buffs_tab"
L5_202353 = require
local L5_202353, L6_202354 = L5_202353("window.actions.depths_chaos.inventory_units_tab"), "window.actions.depths_chaos.inventory_units_tab"

function L6_202354(A0_202355, A1_202356)
  local L2_202357 = L3_202351.baseclass._init, A0_202355
  L2_202357(A0_202355)
  L2_202357 = {}
  L2_202357.buffs = L4_202352(A0_202355, {
    name = TRSTR["depths_chaos.category.buffs"],
    priority = 1
  })
  local L3_202358 = L5_202353, A0_202355
  local L4_202359 = A0_202355, {
    name = TRSTR["depths_chaos.category.units"]
  }
  local L6_202361 = {
    name = TRSTR["depths_chaos.category.units"]
  }
  L6_202361.priority = 2
  L3_202358 = L3_202358(L4_202359, L6_202361)
  L2_202357.units = L3_202358
  A0_202355.tabs = L2_202357
  L2_202357 = A1_202356 or "buffs"
  A0_202355.current_tab = L2_202357
  A0_202355.layout = "ui/actions/depths_chaos/inventory_window.layout"
end

L3_202351._init = L6_202354

function L6_202354(A0_202362)
  L3_202351.baseclass.on_show(A0_202362)
  local L3_202364 = L2_202350, A0_202362, "tabs_panel", A0_202362.tabs
  local L4_202365 = A0_202362, "tabs_panel", A0_202362.tabs, A0_202362.current_tab
  local L3_202364, L5_202366 = L3_202364(L4_202365, "tabs_panel", A0_202362.tabs, A0_202362.current_tab), "tabs_panel"
  A0_202362.tab_bar = L3_202364
  L4_202365 = A0_202362
  L3_202364 = A0_202362.update_notifications
  L3_202364(L4_202365)
end

L3_202351.on_show = L6_202354

function L6_202354(A0_202367)
  L3_202351.baseclass.on_show_modal(A0_202367)
  local L2_202368 = L3_202351.baseclass.on_show_modal
end

L3_202351.on_show_modal = L6_202354

function L6_202354(A0_202369)
  if A0_202369.tab_bar then
    A0_202369.tab_bar:update_notifications()
    local L2_202370 = A0_202369.tab_bar.update_notifications
  end
end

L3_202351.update_notifications = L6_202354

function L6_202354(A0_202371)
  A0_202371:update_notifications()
end

L3_202351.on_tab_changed = L6_202354

function L6_202354(A0_202372)
  if A0_202372.tab_bar then
    local L1_202373, L2_202374 = A0_202372.tab_bar:get_current_tab(), A0_202372.tab_bar
  end
  return L1_202373
end

L3_202351.get_active_page = L6_202354

function L6_202354(A0_202375)
  A0_202375:on_window_close_pressed()
end

L3_202351.on_close_MouseButtonClick = L6_202354
return L3_202351
