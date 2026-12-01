local L0_261810 = require, "utils.common"
local L0_261810, L1_261811 = L0_261810("utils.common"), "utils.common"
L1_261811 = require
L1_261811 = L1_261811("ui.modal_base")
local L2_261812 = L0_261810.class, L1_261811
local L2_261812, L3_261813 = L2_261812(L1_261811), L1_261811
L2_261812.name = "deuse_relic_for_socket"
L2_261812.parent_visible = true

function L3_261813(A0_261814)
  L2_261812.baseclass._init(A0_261814)
  local L2_261815 = L2_261812.baseclass._init
  A0_261814.layout = "ui/hero_relic/alert_equip_socket.layout"
end

L2_261812._init = L3_261813

function L3_261813(A0_261816)
  L2_261812.baseclass.on_show(A0_261816)
  local L1_261817 = A0_261816.root.findWidget, A0_261816.root, "wnd_caption"
  L1_261817 = L1_261817(A0_261816.root, "wnd_caption")
  L1_261817.caption = TRSTR["relic_socket.deuse"]
  local L2_261818 = A0_261816.root.findWidget, A0_261816.root, "title_lb"
  L2_261818 = L2_261818(A0_261816.root, "title_lb")
  L2_261818.caption = TRSTR["relic_socket_alert.deuse_text"]
  local L3_261819 = A0_261816.root.findWidget, A0_261816.root, "descr_label"
  L3_261819 = L3_261819(A0_261816.root, "descr_label")
  L3_261819:setProperty("TextColour", "#ffffff")
  local L7_261823 = L3_261819.setProperty
  L7_261823 = TRSTR
  L7_261823 = L7_261823["relic_socket_alert.destroy_text2"]
  L3_261819.caption = L7_261823
  L7_261823 = A0_261816.root
  L7_261823 = L7_261823.findWidget
  local L5_261821 = L7_261823, "relic_cell"
  local L7_261823, L6_261822 = L7_261823(L5_261821, "relic_cell"), "relic_cell"
  L7_261823.visible = false
end

L2_261812.on_show = L3_261813

function L3_261813(A0_261824, A1_261825)
  A0_261824.accepted = true
  A0_261824:close()
  local L2_261826, L3_261827 = A0_261824.close, A0_261824
end

L2_261812.on_accept_btn_MouseButtonClick = L3_261813
return L2_261812
