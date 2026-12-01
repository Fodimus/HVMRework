local L0_225802, L4_225806, L11_225813 = require, "utils.common", nil
L0_225802 = L0_225802(L4_225806)
L4_225806 = require
L11_225813 = "client.context"
L4_225806 = L4_225806(L11_225813)
L11_225813 = require
local L11_225813, L3_225805 = L11_225813("model.defs"), "model.defs"
L3_225805 = L0_225802.class
L3_225805 = L3_225805(require("ui.tab_page_base"))
local L5_225807 = require("ui.anim.icon")
local L6_225808 = require("model.constants")
local L7_225809 = require("model.commands")
local L8_225810 = require("ui.rewards_fill")
local L9_225811 = require("utils.animation")
local L10_225812 = require("client.utils")
L3_225805.name = "bastion"
local L12_225814 = L0_225802.class
L12_225814 = L12_225814(require("window.bastion.state_not_started"))
local L13_225815 = L0_225802.class
L13_225815 = L13_225815(require("window.bastion.state_requested"))
local L14_225816 = L0_225802.class
L14_225816 = L14_225816(require("window.bastion.state_active"))

function L3_225805._init(A0_225817, A1_225818)
  local L3_225819 = L3_225805.baseclass._init, A0_225817, A1_225818
  local L4_225820 = A0_225817, A1_225818, "ui/bastion/bastion_tab.layout"
  L3_225819(L4_225820, A1_225818, "ui/bastion/bastion_tab.layout")
  local L5_225821 = A1_225818
end

function L3_225805.on_show(A0_225822, ...)
  local L3_225825 = A0_225822.window.root:findWidget("window_content")
  A0_225822.container = L3_225825
  L3_225825 = A0_225822.window
  L3_225825 = L3_225825.thread
  A0_225822.thread = L3_225825
  L3_225825 = L3_225805.baseclass
  L3_225825 = L3_225825.on_show
  L3_225825(A0_225822, ...)
  L3_225825 = A0_225822.root
  L3_225825.size = A0_225822.container.size
  L3_225825 = A0_225822.check_state
  L3_225825(A0_225822)
  local L2_225824 = A0_225822
end

function L3_225805.check_state(A0_225826)
  local L1_225827, L2_225828
  L2_225828 = A0_225826
  L1_225827 = A0_225826.change_state
  local L3_225829, L4_225830 = A0_225826.window:get_state()
  L1_225827(L2_225828, L3_225829, L4_225830)
end

function L3_225805.change_state(A0_225831, A1_225832)
  if A1_225832 == A0_225831.window.s_started or A1_225832 == A0_225831.window.s_completed then
    A0_225831:fill_started()
  elseif A1_225832 == A0_225831.window.s_requested then
    A0_225831:fill_requested()
  else
    local L3_225833 = A0_225831.fill_not_started, A0_225831, nil
    L3_225833(A0_225831, nil)
    local L4_225834 = A0_225831
  end
end

function L3_225805.update_state(A0_225835, A1_225836)
  A0_225835:change_state(A1_225836)
  local L4_225837 = A0_225835.change_state
end

function L3_225805.update_current_state(A0_225838, A1_225839)
  if A0_225838.active_mode and A0_225838.active_mode.update_current_state then
    local L3_225840 = A0_225838.active_mode.update_current_state, A0_225838.active_mode, A1_225839
    L3_225840(A0_225838.active_mode, A1_225839)
    local L4_225841 = A0_225838.active_mode
  end
end

function L3_225805.set_active_mode(A0_225842, A1_225843)
  if A0_225842.active_mode then
    A0_225842.active_mode:deactivate()
  end
  A1_225843:activate()
  local L3_225844 = A1_225843.activate
  A0_225842.active_mode = A1_225843
end

function L3_225805.fill_not_started(A0_225845)
  local L1_225846 = A0_225845.root.findWidget, A0_225845.root, "bastion_not_started"
  L1_225846 = L1_225846(A0_225845.root, "bastion_not_started")
  if not A0_225845.not_started_class then
    A0_225845.not_started_class = L10_225812(L1_225846, A0_225845)
  end
  A0_225845.not_started_class:fill()
  local L2_225847, L3_225848 = A0_225845.set_active_mode, A0_225845, A0_225845.not_started_class
  L2_225847(L3_225848, A0_225845.not_started_class)
  local L4_225849 = A0_225845.not_started_class
end

function L3_225805.fill_requested(A0_225850)
  local L1_225851 = A0_225850.root.findWidget, A0_225850.root, "bastion_requested"
  L1_225851 = L1_225851(A0_225850.root, "bastion_requested")
  if not A0_225850.requested_class then
    A0_225850.requested_class = L11_225813(L1_225851, A0_225850)
  end
  A0_225850.requested_class:fill()
  local L2_225852, L3_225853 = A0_225850.set_active_mode, A0_225850, A0_225850.requested_class
  L2_225852(L3_225853, A0_225850.requested_class)
  local L4_225854 = A0_225850.requested_class
end

function L3_225805.fill_started(A0_225855)
  local L1_225856 = A0_225855.root.findWidget, A0_225855.root, "bastion_active"
  L1_225856 = L1_225856(A0_225855.root, "bastion_active")
  if not A0_225855.active_class then
    A0_225855.active_class = L12_225814(L1_225856, A0_225855)
  end
  A0_225855.active_class:fill()
  local L2_225857, L3_225858 = A0_225855.set_active_mode, A0_225855, A0_225855.active_class
  L2_225857(L3_225858, A0_225855.active_class)
  local L4_225859 = A0_225855.active_class
end

function L3_225805.on_hide(A0_225860)
  L3_225805.baseclass.on_hide(A0_225860)
  if A0_225860.active_mode then
    A0_225860.active_mode:on_hide()
    local L2_225861 = A0_225860.active_mode.on_hide
  end
end

function L3_225805.on_show_modal(A0_225862)
  if A0_225862.active_mode and A0_225862.active_mode.on_show_modal then
    A0_225862.active_mode:on_show_modal()
    local L2_225863 = A0_225862.active_mode.on_show_modal
  end
end

function L3_225805.on_close(A0_225864)
  if A0_225864.not_started_class then
    A0_225864.not_started_class:on_close()
    local L2_225865 = A0_225864.not_started_class.on_close
  end
end

function L3_225805.update_dots(A0_225866)
  if A0_225866.window and A0_225866.window.update_dots then
    A0_225866.window:update_dots()
    local L2_225867 = A0_225866.window.update_dots
  end
end

function L3_225805.get_need_notification(A0_225868)
  if A0_225868.active_mode and A0_225868.active_mode.get_need_notification then
    do return A0_225868.active_mode:get_need_notification() end
    local L2_225869 = A0_225868.active_mode.get_need_notification
  end
end

function L3_225805.on_setup_defenders_click(A0_225870, A1_225871)
  local L2_225872, L6_225876 = require, "window.bastion.select_defenders_modal"
  L2_225872 = L2_225872(L6_225876)
  L6_225876 = L2_225872
  L6_225876 = L6_225876({slot = A1_225871})
  L6_225876:show()
  local L4_225874, L5_225875 = A0_225870.start_thread, A0_225870, function()
    L3_225873:wait_close()
    if L3_225873.accepted then
      local L4_225881 = L3_225873:get_choosed_defenders(), L1_225803.instance.bastion:set_save_command(A1_225871, (L3_225873:get_choosed_defenders()))
      A0_225870.not_started_class:update_defenders(A1_225871)
      local L3_225880 = A0_225870.not_started_class.update_defenders
    end
    L4_225881 = A0_225870.not_started_class
    L3_225880 = L4_225881
    L4_225881 = L4_225881.update_buttons
    L4_225881(L3_225880)
  end
  L4_225874(L5_225875, function()
    L3_225873:wait_close()
    if L3_225873.accepted then
      local L4_225881 = L3_225873:get_choosed_defenders(), L1_225803.instance.bastion:set_save_command(A1_225871, (L3_225873:get_choosed_defenders()))
      A0_225870.not_started_class:update_defenders(A1_225871)
      local L3_225880 = A0_225870.not_started_class.update_defenders
    end
    L4_225881 = A0_225870.not_started_class
    L3_225880 = L4_225881
    L4_225881 = L4_225881.update_buttons
    L4_225881(L3_225880)
  end)
end

return L3_225805
