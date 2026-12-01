local L0_211034 = require, "utils.common"
local L0_211034, L1_211035 = L0_211034("utils.common"), "utils.common"
L1_211035 = require
local L1_211035, L2_211036 = L1_211035("ui.modal_base"), "ui.modal_base"
L2_211036 = require
L2_211036 = L2_211036("ui.tab_bar")
local L3_211037 = L0_211034.class, L1_211035
local L3_211037, L4_211038 = L3_211037(L1_211035), L1_211035
L3_211037.name = "he_inventory"
L4_211038 = require
local L4_211038, L5_211039 = L4_211038("window.actions.hero_event.inventory_buffs_tab"), "window.actions.hero_event.inventory_buffs_tab"
L5_211039 = require
local L5_211039, L6_211040 = L5_211039("window.actions.hero_event.inventory_tags_tab"), "window.actions.hero_event.inventory_tags_tab"

function L6_211040(A0_211041, A1_211042)
  local L2_211043 = L3_211037.baseclass._init, A0_211041
  L2_211043(A0_211041)
  L2_211043 = {}
  L2_211043.buffs = L4_211038(A0_211041, {
    name = TRSTR["he_inventory.category.buffs"],
    priority = 1
  })
  local L3_211044 = L5_211039, A0_211041
  local L4_211045 = A0_211041, {
    name = TRSTR["he_inventory.category.tags"]
  }
  local L6_211047 = {
    name = TRSTR["he_inventory.category.tags"]
  }
  L6_211047.priority = 2
  L3_211044 = L3_211044(L4_211045, L6_211047)
  L2_211043.tags = L3_211044
  A0_211041.tabs = L2_211043
  L2_211043 = A1_211042 or "buffs"
  A0_211041.current_tab = L2_211043
  A0_211041.layout = "ui/actions/hero_event/inventory_window.layout"
end

L3_211037._init = L6_211040

function L6_211040(A0_211048)
  L3_211037.baseclass.on_show(A0_211048)
  local L3_211050 = L2_211036, A0_211048, "tabs_panel", A0_211048.tabs
  local L4_211051 = A0_211048, "tabs_panel", A0_211048.tabs, A0_211048.current_tab
  local L3_211050, L5_211052 = L3_211050(L4_211051, "tabs_panel", A0_211048.tabs, A0_211048.current_tab), "tabs_panel"
  A0_211048.tab_bar = L3_211050
  L4_211051 = A0_211048
  L3_211050 = A0_211048.update_empty_not
  L3_211050(L4_211051)
  L4_211051 = A0_211048
  L3_211050 = A0_211048.update_notifications
  L3_211050(L4_211051)
end

L3_211037.on_show = L6_211040

function L6_211040(A0_211053)
  L3_211037.baseclass.on_show_modal(A0_211053)
  A0_211053:update_items()
  local L2_211054 = A0_211053.update_items
end

L3_211037.on_show_modal = L6_211040

function L6_211040(A0_211055)
  if A0_211055.tab_bar then
    A0_211055.tab_bar:update_notifications()
    local L2_211056 = A0_211055.tab_bar.update_notifications
  end
end

L3_211037.update_notifications = L6_211040

function L6_211040(A0_211057)
  A0_211057:update_notifications()
  A0_211057:update_empty_not()
end

L3_211037.on_tab_changed = L6_211040

function L6_211040(A0_211058)
  local L1_211059 = A0_211058:get_active_page()
  if L1_211059 and L1_211059.update_items then
    L1_211059:update_items()
  end
  A0_211058:update_empty_not()
  local L3_211060 = A0_211058.update_empty_not
end

L3_211037.update_items = L6_211040

function L6_211040(A0_211061)
  if A0_211061.tab_bar then
    local L1_211062, L2_211063 = A0_211061.tab_bar:get_current_tab(), A0_211061.tab_bar
  end
  return L1_211062
end

L3_211037.get_active_page = L6_211040

function L6_211040(A0_211064)
  local L1_211065 = A0_211064:get_active_page()
  local L2_211066 = L1_211065 and L1_211065:has_items()
  A0_211064.root:findWidget("empty_message").visible = not L2_211066
  A0_211064.root:findWidget("bg_1").visible = L2_211066
  local L5_211069 = A0_211064.root:findWidget("bg_2")
  L5_211069.visible = L2_211066
  L5_211069 = A0_211064.update_notifications
  L5_211069(A0_211064)
  local L4_211068 = A0_211064
end

L3_211037.update_empty_not = L6_211040

function L6_211040(A0_211070)
  A0_211070:on_window_close_pressed()
end

L3_211037.on_close_MouseButtonClick = L6_211040
return L3_211037
