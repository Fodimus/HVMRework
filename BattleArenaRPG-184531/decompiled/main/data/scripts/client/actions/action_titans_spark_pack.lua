local L0_85169, L4_85173 = require, "client.context"
L0_85169 = L0_85169(L4_85173)
L4_85173 = require
local L4_85173, L2_85171 = L4_85173("utils.common"), "utils.common"
L2_85171 = require
local L2_85171, L3_85172 = L2_85171("ui.scene_manager"), "ui.scene_manager"
L3_85172 = L4_85173.class
local L5_85174 = require("client.actions.action_with_btn")
L3_85172 = L3_85172(L5_85174, require("client.actions.action_with_btn"))
L3_85172.main_btn_layout = "ui/main/action_icon.layout"
L3_85172.priority = 3

function L5_85174(A0_85175)
  local L2_85176 = L3_85172.baseclass._init, A0_85175, "titans_spark_pack"
  L2_85176(A0_85175, "titans_spark_pack")
  local L3_85177 = A0_85175
end

L3_85172._init = L5_85174

function L5_85174(A0_85178)
  local L1_85179 = A0_85178:get()
  if L1_85179.active then
    local L2_85180 = require("window.actions.titans_spark_pack_wnd")()
    L2_85180:show()
    local L3_85181, L4_85182 = L2_85180.show, L2_85180
  end
end

L3_85172.on_click = L5_85174

function L5_85174(A0_85183)
  if L2_85171.current_scene and L2_85171.current_scene.name == "TitansHomeScene" then
    local L1_85184, L2_85185 = A0_85183:get(), A0_85183
    L2_85185 = L1_85184.active
    return L2_85185
  end
end

L3_85172.need_show_btn = L5_85174
return L3_85172
