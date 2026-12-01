local L0_257741 = require, "utils.common"
local L0_257741, L1_257742 = L0_257741("utils.common"), "utils.common"
L1_257742 = require
local L1_257742, L2_257743 = L1_257742("ui.modal_base"), "ui.modal_base"
L2_257743 = require
local L2_257743, L3_257744 = L2_257743("model.defs"), "model.defs"
L3_257744 = require
local L3_257744, L4_257745 = L3_257744("ui.message_box"), "ui.message_box"
L4_257745 = require
local L4_257745, L5_257746 = L4_257745("client.context"), "client.context"
L5_257746 = require
local L5_257746, L6_257747 = L5_257746("model.constants"), "model.constants"
L6_257747 = require
local L6_257747, L7_257748 = L6_257747("model.commands"), "model.commands"
L7_257748 = require
local L7_257748, L8_257749 = L7_257748("ui.utils"), "ui.utils"
L8_257749 = require
local L8_257749, L9_257750 = L8_257749("ui.popup"), "ui.popup"
L9_257750 = require
local L9_257750, L10_257751 = L9_257750("ui.string"), "ui.string"
L10_257751 = require
local L10_257751, L11_257752 = L10_257751("ui.busy_indicator"), "ui.busy_indicator"
L11_257752 = require
local L11_257752, L12_257753 = L11_257752("ui.tab_bar"), "ui.tab_bar"
L12_257753 = require
local L12_257753, L13_257754 = L12_257753("ui.notification_popup"), "ui.notification_popup"
L13_257754 = require
L13_257754 = L13_257754("window.guild.manage.guild_info_controller")
local L14_257755 = L0_257741.class, L1_257742
local L14_257755, L15_257756 = L14_257755(L1_257742), L1_257742
L14_257755.name = "guild_info"
L14_257755.show_sound = "tap_aliance"

function L15_257756(A0_257757, A1_257758, A2_257759)
  L14_257755.baseclass._init(A0_257757)
  A0_257757.layout = "ui/guild/guild_info.layout"
  A0_257757.guild_info_controller = L13_257754(A0_257757, A1_257758)
  A0_257757.info_tab = require("window.guild.guild_tab_manage")(A0_257757, A1_257758)
  local L3_257760 = require("window.guild.guild_tab_events"), A0_257757
  local L4_257761 = A0_257757, A1_257758
  local L3_257760, L5_257762 = L3_257760(L4_257761, A1_257758), A1_257758
  A0_257757.events_tab = L3_257760
  L3_257760 = {}
  L4_257761 = A0_257757.info_tab
  L3_257760.info = L4_257761
  L4_257761 = A0_257757.events_tab
  L3_257760.events = L4_257761
  A0_257757.tabs = L3_257760
  A0_257757.join_action = A2_257759
  A0_257757.guild_id = A1_257758
end

L14_257755._init = L15_257756

function L15_257756(A0_257763)
  return A0_257763.guild_info_controller
end

L14_257755.get_guild_info_controller = L15_257756

function L15_257756(A0_257764)
  L14_257755.baseclass.on_show(A0_257764)
  A0_257764.page_container = A0_257764.root:findWidget("page")
  local L3_257766 = L11_257752, A0_257764, "tabs_panel", A0_257764.tabs
  local L4_257767 = A0_257764, "tabs_panel", A0_257764.tabs, "info"
  local L3_257766, L5_257768 = L3_257766(L4_257767, "tabs_panel", A0_257764.tabs, "info"), "tabs_panel"
  A0_257764.tab_bar = L3_257766
  L3_257766 = A0_257764.guild_info_controller
  L4_257767 = L3_257766
  L3_257766 = L3_257766.update_guild_info
  L3_257766(L4_257767)
end

L14_257755.on_show = L15_257756

function L15_257756(A0_257769)
  local L3_257772 = L10_257751, A0_257769.root.findWidget, A0_257769.root, "busy"
  local L4_257773 = A0_257769.root:findWidget("busy")
  L3_257772 = L3_257772(L4_257773, A0_257769.root:findWidget("busy"))
  A0_257769.busy = L3_257772
  L3_257772 = A0_257769.active_tab
  if L3_257772 then
    L3_257772 = A0_257769.active_tab
    L3_257772 = L3_257772.root
    L3_257772.visible = false
  end
  L3_257772 = A0_257769.busy
  if L3_257772 then
    L3_257772 = A0_257769.busy
    L4_257773 = L3_257772
    L3_257772 = L3_257772.show
    L3_257772(L4_257773)
  end
  L3_257772 = false
  return L3_257772
end

L14_257755.on_start_loading = L15_257756

function L15_257756(A0_257774)
  if A0_257774.active_tab then
    A0_257774.active_tab.root.visible = true
  end
  if A0_257774.busy then
    A0_257774.busy:hide()
    local L1_257775, L2_257776 = A0_257774.busy.hide, A0_257774.busy
  end
end

L14_257755.on_finish_loading = L15_257756

function L15_257756(A0_257777, A1_257778)
  if A0_257777.active_tab and A0_257777.active_tab.fill_guild_info then
    local L3_257779 = A0_257777.active_tab.fill_guild_info, A0_257777.active_tab, A1_257778
    L3_257779(A0_257777.active_tab, A1_257778)
    local L4_257780 = A0_257777.active_tab
  end
end

L14_257755.fill_guild_info = L15_257756

function L15_257756(A0_257781, A1_257782)
  L14_257755.baseclass.on_show_modal()
  if A0_257781.active_tab and A0_257781.active_tab.on_show_modal then
    A0_257781.active_tab:on_show_modal()
    local L3_257783 = A0_257781.active_tab.on_show_modal
  end
end

L14_257755.on_show_modal = L15_257756

function L15_257756(A0_257784, A1_257785, A2_257786)
  A1_257785.container = A0_257784.page_container
  A0_257784.active_tab = A1_257785
end

L14_257755.on_tab_change = L15_257756

function L15_257756(A0_257787)
  A0_257787.guild_info_controller:update_guild_info()
  local L2_257788 = A0_257787.guild_info_controller.update_guild_info
end

L14_257755.on_tab_changed = L15_257756

function L15_257756(A0_257789, A1_257790)
  L14_257755.baseclass.update(A0_257789, A1_257790)
  if A0_257789.active_tab.update then
    local L3_257791 = A0_257789.active_tab.update, A0_257789.active_tab, A1_257790
    L3_257791(A0_257789.active_tab, A1_257790)
    local L4_257792 = A0_257789.active_tab
  end
end

L14_257755.update = L15_257756

function L15_257756(A0_257793, ...)
  L14_257755.baseclass.process_events(A0_257793, ...)
  if A0_257793.active_tab.process_events then
    A0_257793.active_tab:process_events()
    local L1_257794, L2_257795 = A0_257793.active_tab.process_events, A0_257793.active_tab
  end
end

L14_257755.process_events = L15_257756

function L15_257756(A0_257796)
  A0_257796.tab_bar:on_close()
  A0_257796.guild_info_controller:on_close()
  if A0_257796.notification_popup then
    A0_257796.notification_popup:close()
  end
  local L1_257797 = L14_257755.baseclass.on_close, A0_257796
  L1_257797(A0_257796)
  local L2_257798 = A0_257796
end

L14_257755.on_close = L15_257756

function L15_257756(A0_257799)
  A0_257799:on_window_close_pressed()
end

L14_257755.on_close_MouseButtonClick = L15_257756

function L15_257756(A0_257800, A1_257801, A2_257802)
  if not A0_257800.notification_popup then
    local L7_257807 = L12_257753, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_257800.root
    local L8_257808 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_257800.root)
    L8_257808 = L8_257808[1]
    L7_257807 = L7_257807(L8_257808)
    A0_257800.notification_popup = L7_257807
  end
  L7_257807 = A0_257800.notification_popup
  L8_257808 = L7_257807
  L7_257807 = L7_257807.show_on_widget
  local L5_257805 = A1_257801, A2_257802
  L7_257807(L8_257808, L5_257805, A2_257802)
  local L6_257806 = A2_257802
end

L14_257755.show_notification_popup = L15_257756
return L14_257755
