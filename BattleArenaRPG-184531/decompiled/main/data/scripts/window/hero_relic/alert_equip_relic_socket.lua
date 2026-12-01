local L0_261828 = require, "utils.common"
local L0_261828, L1_261829 = L0_261828("utils.common"), "utils.common"
L1_261829 = require
local L1_261829, L2_261830 = L1_261829("ui.modal_base"), "ui.modal_base"
L2_261830 = require
local L2_261830, L3_261831 = L2_261830("ui.relic_cell"), "ui.relic_cell"
L3_261831 = require
L3_261831 = L3_261831("ui.utils")
local L4_261832 = L0_261828.class, L1_261829
local L4_261832, L5_261833 = L4_261832(L1_261829), L1_261829
L4_261832.name = "find_relic_for_socket"
L4_261832.parent_visible = true

function L5_261833(A0_261834, A1_261835, A2_261836)
  L4_261832.baseclass._init(A0_261834)
  local L4_261837 = L4_261832.baseclass._init
  A0_261834.layout = "ui/hero_relic/alert_equip_socket.layout"
  A0_261834._relic = A2_261836
end

L4_261832._init = L5_261833

function L5_261833(A0_261838)
  L4_261832.baseclass.on_show(A0_261838)
  local L1_261839 = A0_261838.root.findWidget, A0_261838.root, "wnd_caption"
  L1_261839 = L1_261839(A0_261838.root, "wnd_caption")
  local L2_261840, L3_261841 = A0_261838.root.findWidget, A0_261838.root, "relic_cell"
  L2_261840 = L2_261840(L3_261841, "relic_cell")
  L3_261841 = L2_261830.fill_layout
  L3_261841(L2_261840, {
    id = A0_261838._relic.id,
    tag = A0_261838._relic.tag
  })
  L3_261841 = L3_261831.center_widgets_in_container_h
  local L4_261842 = A0_261838.root, {L2_261840, L1_261839}
  local L5_261843 = {L2_261840, L1_261839}, L2_261840
  local L7_261845 = L2_261840
  L7_261845 = 0
  L3_261841(L4_261842, L5_261843, L7_261845)
end

L4_261832.on_show = L5_261833

function L5_261833(A0_261846, A1_261847)
  A0_261846.accepted = true
  A0_261846:close()
  local L2_261848, L3_261849 = A0_261846.close, A0_261846
end

L4_261832.on_accept_btn_MouseButtonClick = L5_261833
return L4_261832
