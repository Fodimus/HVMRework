local L0_83103, L3_83106 = require, "utils.common"
L0_83103 = L0_83103(L3_83106)
L3_83106 = require
local L3_83106, L2_83105 = L3_83106("client.context"), "client.context"
L2_83105 = L0_83103.class
local L4_83107 = require("client.actions.action_with_btn")
L2_83105 = L2_83105(L4_83107, require("client.actions.action_with_btn"))
L2_83105.main_btn_layout = "ui/main/action_choose_side_icon.layout"
L2_83105.priority = 9.1

function L4_83107(A0_83108)
  local L2_83109 = L2_83105.baseclass._init, A0_83108, "choose_side"
  L2_83109(A0_83108, "choose_side")
  local L3_83110 = A0_83108
end

L2_83105._init = L4_83107

function L4_83107(A0_83111)
  local L1_83112 = A0_83111:get()
  local L2_83113 = L1_83112.active
  if L1_83112.active then
    L2_83113 = require
    L2_83113 = L2_83113("window.choose_side.choose_side_modal")
    local L3_83114 = L2_83113()
    L3_83114:show()
    local L4_83115, L5_83116 = L3_83114.show, L3_83114
  end
end

L2_83105.on_click = L4_83107

function L4_83107(A0_83117)
  local L1_83118, L2_83119 = A0_83117:get(), A0_83117
  L2_83119 = L1_83118.active
  return L2_83119
end

L2_83105.need_show_btn = L4_83107

function L4_83107(A0_83120)
  local L1_83121, L2_83122
  L1_83121 = L1_83104.instance
  L1_83121 = L1_83121.model
  L1_83121 = L1_83121.user
  L1_83121 = L1_83121.tutorial
  L1_83121 = L1_83121.intro
  L2_83122 = 100 <= L1_83121
  return L2_83122
end

L2_83105.lock_for_visible = L4_83107
return L2_83105
