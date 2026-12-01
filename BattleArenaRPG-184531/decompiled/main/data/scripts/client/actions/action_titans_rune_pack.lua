local L0_85152, L4_85156 = require, "client.context"
L0_85152 = L0_85152(L4_85156)
L4_85156 = require
local L4_85156, L2_85154 = L4_85156("utils.common"), "utils.common"
L2_85154 = require
local L2_85154, L3_85155 = L2_85154("ui.scene_manager"), "ui.scene_manager"
L3_85155 = L4_85156.class
local L5_85157 = require("client.actions.action_with_btn")
L3_85155 = L3_85155(L5_85157, require("client.actions.action_with_btn"))
L3_85155.main_btn_layout = "ui/main/action_icon.layout"
L3_85155.priority = 2

function L5_85157(A0_85158)
  local L2_85159 = L3_85155.baseclass._init, A0_85158, "titans_rune_pack"
  L2_85159(A0_85158, "titans_rune_pack")
  local L3_85160 = A0_85158
end

L3_85155._init = L5_85157

function L5_85157(A0_85161)
  local L1_85162 = A0_85161:get()
  if L1_85162.active then
    local L2_85163 = require("window.actions.titans_rune_pack_wnd")()
    L2_85163:show()
    local L3_85164, L4_85165 = L2_85163.show, L2_85163
  end
end

L3_85155.on_click = L5_85157

function L5_85157(A0_85166)
  if L2_85154.current_scene and L2_85154.current_scene.name == "TitansHomeScene" then
    local L1_85167, L2_85168 = A0_85166:get(), A0_85166
    L2_85168 = L1_85167.active
    return L2_85168
  end
end

L3_85155.need_show_btn = L5_85157
return L3_85155
