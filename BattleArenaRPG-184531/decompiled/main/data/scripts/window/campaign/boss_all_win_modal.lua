local L0_228605 = require, "utils.common"
local L0_228605, L1_228606 = L0_228605("utils.common"), "utils.common"
L1_228606 = require
local L1_228606, L2_228607 = L1_228606("ui.modal_base"), "ui.modal_base"
L2_228607 = require
L2_228607 = L2_228607("ui.utils")
local L3_228608 = L0_228605.class, L1_228606
local L3_228608, L4_228609 = L3_228608(L1_228606), L1_228606
L3_228608.name = "campaign_boss_win"

function L4_228609(A0_228610, A1_228611)
  L3_228608.baseclass._init(A0_228610)
  local L3_228612 = L3_228608.baseclass._init
  A0_228610.layout = "ui/campaign/boss_all_win.layout"
  A0_228610.icon = A1_228611
end

L3_228608._init = L4_228609

function L4_228609(A0_228613)
  L3_228608.baseclass.on_show(A0_228613)
  local L1_228614, L2_228615 = A0_228613.root.findWidget, A0_228613.root, "boss_icon"
  L1_228614 = L1_228614(L2_228615, "boss_icon")
  L2_228615 = L2_228607.get_avatar_image
  local L2_228615, L3_228616 = L2_228615(A0_228613.icon), A0_228613.icon
  L1_228614.image = L2_228615
end

L3_228608.on_show = L4_228609

function L4_228609(A0_228617)
  A0_228617:close()
end

L3_228608.on_ok_MouseButtonClick = L4_228609
return L3_228608
