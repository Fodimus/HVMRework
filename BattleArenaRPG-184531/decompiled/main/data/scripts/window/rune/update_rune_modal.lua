local L0_282268 = require, "utils.common"
local L0_282268, L1_282269 = L0_282268("utils.common"), "utils.common"
L1_282269 = require
local L1_282269, L2_282270 = L1_282269("ui.modal_base"), "ui.modal_base"
L2_282270 = require
local L2_282270, L3_282271 = L2_282270("ui.tab_bar"), "ui.tab_bar"
L3_282271 = require
local L3_282271, L4_282272 = L3_282271("window.rune.up_level_tab"), "window.rune.up_level_tab"
L4_282272 = require
local L4_282272, L5_282273 = L4_282272("window.rune.up_rank_tab"), "window.rune.up_rank_tab"
L5_282273 = require
local L5_282273, L6_282274 = L5_282273("window.rune.sell_tab"), "window.rune.sell_tab"
L6_282274 = require
local L6_282274, L7_282275 = L6_282274("window.vip.vip_shop_modal"), "window.vip.vip_shop_modal"
L7_282275 = require
local L7_282275, L8_282276 = L7_282275("ui.actions"), "ui.actions"
L8_282276 = require
L8_282276 = L8_282276("model.defs")
local L9_282277 = L0_282268.class, L1_282269
local L9_282277, L10_282278 = L9_282277(L1_282269), L1_282269
L9_282277.parent_visible = true
L9_282277.name = "update_rune"

function L10_282278(A0_282279, A1_282280, A2_282281)
  L9_282277.baseclass._init(A0_282279)
  local L3_282282 = A0_282279.update_rune_data, A0_282279, A1_282280.id
  L3_282282(A0_282279, A1_282280.id, A1_282280.level)
  local L6_282285 = A0_282279
  A0_282279.layout = "ui/rune/update_rune_window.layout"
  A0_282279._time = 0
  L3_282282 = {}
  L6_282285 = L3_282271
  L6_282285 = L6_282285(A0_282279)
  L3_282282.level = L6_282285
  L6_282285 = L4_282272
  L6_282285 = L6_282285(A0_282279)
  L3_282282.rank = L6_282285
  L6_282285 = L5_282273
  local L6_282285, L5_282284 = L6_282285(A0_282279), A0_282279
  L3_282282.sell = L6_282285
  A0_282279.tabs = L3_282282
  A0_282279.active_tab = A2_282281
end

L9_282277._init = L10_282278

function L10_282278(A0_282286)
  local L1_282287
  L1_282287 = A0_282286.active_tab
  L1_282287 = L1_282287 or "level"
  L9_282277.baseclass.on_show(A0_282286)
  local L4_282290 = L2_282270, A0_282286, "tabs_panel", A0_282286.tabs
  local L5_282291 = A0_282286, "tabs_panel", A0_282286.tabs, L1_282287
  local L4_282290, L6_282292 = L4_282290(L5_282291, "tabs_panel", A0_282286.tabs, L1_282287), "tabs_panel"
  A0_282286.tab_bar = L4_282290
  L5_282291 = A0_282286
  L4_282290 = A0_282286.update_dots
  L4_282290(L5_282291)
end

L9_282277.on_show = L10_282278

function L10_282278(A0_282293)
  if A0_282293.tab_bar then
    A0_282293.tab_bar:update_notifications()
    local L2_282294 = A0_282293.tab_bar.update_notifications
  end
end

L9_282277.update_dots = L10_282278

function L10_282278(A0_282295)
  L9_282277.baseclass.on_show_modal()
  local L1_282296 = A0_282295.tab_bar:get_current_tab()
  if L1_282296 and L1_282296.on_show_modal then
    L1_282296:on_show_modal()
    local L2_282297, L3_282298 = L1_282296.on_show_modal, L1_282296
  end
end

L9_282277.on_show_modal = L10_282278

function L10_282278(A0_282299, A1_282300)
  L9_282277.baseclass.update(A0_282299, A1_282300)
  if A0_282299.tab_bar then
    local L3_282301 = A0_282299.tab_bar:get_current_tab().update, A0_282299.tab_bar:get_current_tab(), A1_282300
    L3_282301(A0_282299.tab_bar:get_current_tab(), A1_282300)
    local L4_282302 = A0_282299.tab_bar:get_current_tab()
  end
end

L9_282277.update = L10_282278

function L10_282278(A0_282303, ...)
  local L3_282306 = A0_282303.tab_bar:get_current_tab(), A0_282303.tab_bar and A0_282303.tab_bar:get_current_tab() and A0_282303.tab_bar:get_current_tab().on_close and A0_282303.tab_bar:get_current_tab():on_close()
  L3_282306 = L9_282277.baseclass
  L3_282306 = L3_282306.on_close
  L3_282306(A0_282303)
  local L2_282305 = A0_282303
end

L9_282277.on_close = L10_282278

function L10_282278(A0_282307, A1_282308)
  L7_282275.add_gold(A1_282308)
  local L3_282309 = L7_282275.add_gold
end

L9_282277.go_to_gold = L10_282278

function L10_282278(A0_282310)
  L6_282274():show()
  local L2_282311 = L6_282274().show
end

L9_282277.go_to_vip_shop = L10_282278

function L10_282278(A0_282312)
  return A0_282312._rune_data
end

L9_282277.get_rune_data = L10_282278

function L10_282278(A0_282313, A1_282314, A2_282315)
  local L3_282316, L4_282317, L5_282318
  L3_282316 = L8_282276.runes
  L3_282316 = L3_282316.by_id
  L3_282316 = L3_282316[A1_282314]
  L4_282317 = L8_282276.runes_rank_up
  L4_282317 = L4_282317.by_id
  L5_282318 = L3_282316.quality
  L4_282317 = L4_282317[L5_282318]
  L4_282317 = L4_282317.max_level
  L5_282318 = {}
  L5_282318.id = A1_282314
  L5_282318.level = A2_282315
  L5_282318.def = L3_282316
  L5_282318.max_level = L4_282317
  A0_282313._rune_data = L5_282318
end

L9_282277.update_rune_data = L10_282278

function L10_282278(A0_282319)
  local L1_282320
  A0_282319._changes = true
end

L9_282277.set_changes = L10_282278

function L10_282278(A0_282321)
  local L1_282322
  A0_282321.is_lock = true
end

L9_282277.lock = L10_282278

function L10_282278(A0_282323)
  local L1_282324
  A0_282323.is_lock = nil
end

L9_282277.unlock = L10_282278

function L10_282278(A0_282325)
  local L1_282326
  L1_282326 = A0_282325.is_lock
  L1_282326 = not L1_282326
  return L1_282326
end

L9_282277.on_tab_click = L10_282278
return L9_282277
