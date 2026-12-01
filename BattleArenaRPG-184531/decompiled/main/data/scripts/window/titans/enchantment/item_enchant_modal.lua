local L0_289862 = require, "utils.common"
local L0_289862, L1_289863 = L0_289862("utils.common"), "utils.common"
L1_289863 = require
local L1_289863, L2_289864 = L1_289863("ui.modal_base"), "ui.modal_base"
L2_289864 = require
local L2_289864, L3_289865 = L2_289864("ui.notification_popup"), "ui.notification_popup"
L3_289865 = require
local L3_289865, L4_289866 = L3_289865("ui.tab_bar"), "ui.tab_bar"
L4_289866 = require
local L4_289866, L5_289867 = L4_289866("window.titans.enchantment.stars_tab"), "window.titans.enchantment.stars_tab"
L5_289867 = require
L5_289867 = L5_289867("window.titans.enchantment.levels_tab")
local L6_289868 = L0_289862.class, L1_289863
local L6_289868, L7_289869 = L6_289868(L1_289863), L1_289863
L6_289868.name = "titan_item_update_modal"

function L7_289869(A0_289870, A1_289871, A2_289872, A3_289873)
  local L4_289874 = L6_289868.baseclass._init, A0_289870
  L4_289874(A0_289870)
  A0_289870.layout = "ui/titans/item_enchant_window.layout"
  L4_289874 = {}
  L4_289874.stars = L4_289866(A0_289870)
  local L5_289875 = L5_289867, A0_289870
  local L5_289875, L6_289876 = L5_289875(A0_289870), A0_289870
  L4_289874.levels = L5_289875
  A0_289870.tabs = L4_289874
  A0_289870.active_tab = A3_289873
  A0_289870.hero = A1_289871
  L4_289874 = {}
  A0_289870.equipment = L4_289874
  L4_289874 = A2_289872 or -1
  A0_289870.selected_position = L4_289874
end

L6_289868._init = L7_289869

function L7_289869(A0_289877)
  local L1_289878
  L1_289878 = A0_289877.active_tab
  L1_289878 = L1_289878 or "stars"
  L6_289868.baseclass.on_show(A0_289877)
  A0_289877.tab_bar = L3_289865(A0_289877, "tabs_panel", A0_289877.tabs, L1_289878)
  A0_289877:update_dots()
  local L2_289879 = L2_289864, MyGUI
  local L4_289881 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout"
  local L5_289882 = MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", ""
  local L6_289883 = "ui/common/notification_popup.layout", "", A0_289877.root
  local L4_289881, L7_289884 = L4_289881(L5_289882, L6_289883, "", A0_289877.root), ""
  L4_289881 = L4_289881[1]
  L2_289879 = L2_289879(L4_289881)
  A0_289877.error_msg_popup = L2_289879
end

L6_289868.on_show = L7_289869

function L7_289869(A0_289885)
  if A0_289885.tab_bar then
    A0_289885.tab_bar:update_notifications()
    local L2_289886 = A0_289885.tab_bar.update_notifications
  end
end

L6_289868.update_dots = L7_289869

function L7_289869(A0_289887)
  L6_289868.baseclass.on_show_modal(A0_289887)
  if A0_289887.tab_bar then
    local L1_289888 = A0_289887.tab_bar:get_current_tab()
    if L1_289888 and L1_289888.on_show_modal then
      L1_289888:on_show_modal()
      local L2_289889, L3_289890 = L1_289888.on_show_modal, L1_289888
    end
  end
end

L6_289868.on_show_modal = L7_289869

function L7_289869(A0_289891)
  A0_289891.error_msg_popup:close()
  local L1_289892 = L6_289868.baseclass.on_close, A0_289891
  L1_289892(A0_289891)
  local L2_289893 = A0_289891
end

L6_289868.on_close = L7_289869

function L7_289869(A0_289894, A1_289895)
  L6_289868.baseclass.update(A0_289894, A1_289895)
  if A0_289894.tab_bar then
    local L3_289896 = A0_289894.tab_bar:get_current_tab().update, A0_289894.tab_bar:get_current_tab(), A1_289895
    L3_289896(A0_289894.tab_bar:get_current_tab(), A1_289895)
    local L4_289897 = A0_289894.tab_bar:get_current_tab()
  end
end

L6_289868.update = L7_289869

function L7_289869(A0_289898, A1_289899, A2_289900)
  local L3_289901
  L3_289901 = A1_289899.absoluteRect
  local L4_289902, L5_289903 = A0_289898.error_msg_popup.show, A0_289898.error_msg_popup, A0_289898.error_msg_popup
  local L8_289906 = A0_289898.error_msg_popup:get_baloon_pos(L3_289901)
  L4_289902(L5_289903, L8_289906, A2_289900)
  local L7_289905 = A2_289900
end

L6_289868.show_msg_popup = L7_289869

function L7_289869(A0_289907, A1_289908)
  L6_289868.baseclass.process_events(A0_289907, A1_289908)
  if A0_289907.tab_bar then
    local L3_289909 = A0_289907.tab_bar:get_current_tab().process_events, A0_289907.tab_bar:get_current_tab(), A1_289908
    L3_289909(A0_289907.tab_bar:get_current_tab(), A1_289908)
    local L4_289910 = A0_289907.tab_bar:get_current_tab()
  end
end

L6_289868.process_events = L7_289869
return L6_289868
