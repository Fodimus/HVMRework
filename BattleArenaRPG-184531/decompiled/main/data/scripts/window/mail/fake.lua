local L0_268804 = require, "utils.common"
local L0_268804, L1_268805 = L0_268804("utils.common"), "utils.common"
L1_268805 = require
local L1_268805, L2_268806 = L1_268805("window.mail.letter"), "window.mail.letter"
L2_268806 = require
local L2_268806, L3_268807 = L2_268806("model.constants"), "model.constants"
L3_268807 = require
local L3_268807, L4_268808 = L3_268807("model.defs"), "model.defs"
L4_268808 = require
local L4_268808, L5_268809 = L4_268808("client.context"), "client.context"
L5_268809 = require
L5_268809 = L5_268809("utils.time")
local L6_268810 = L0_268804.class, L1_268805
local L6_268810, L7_268811 = L6_268810(L1_268805), L1_268805

function L7_268811(A0_268812, A1_268813)
  local L3_268814 = L6_268810.baseclass._init, A0_268812, A1_268813
  L3_268814(A0_268812, A1_268813)
  local L4_268815 = A0_268812
end

L6_268810._init = L7_268811

function L7_268811(A0_268816)
  return nil
end

L6_268810.get_rewards = L7_268811

function L7_268811(A0_268817)
  return 1
end

L6_268810.sort_priority = L7_268811

function L7_268811(A0_268818)
  return A0_268818.remove_at
end

L6_268810.get_remove_at = L7_268811

function L7_268811(A0_268819)
  return A0_268819.created_at
end

L6_268810.get_created_at = L7_268811

function L7_268811(A0_268820)
  return A0_268820.accept_button
end

L6_268810.get_button = L7_268811

function L7_268811(A0_268821)
  local L1_268822
  L1_268822 = A0_268821.accept_button
  if L1_268822 then
    L1_268822 = A0_268821.accept_button
    L1_268822 = L1_268822 ~= ""
  end
  return L1_268822
end

L6_268810.get_show_button = L7_268811

function L7_268811(A0_268823)
  if A0_268823.build_icon_cb then
    A0_268823.build_icon_cb(A0_268823.layout)
  else
    local L1_268824, L2_268825 = A0_268823.layout.findWidget, A0_268823.layout, "letter_icon"
    local L1_268824, L3_268826 = L1_268824(L2_268825, "letter_icon"), "letter_icon"
    L1_268824.visible = true
  end
end

L6_268810.build_icon = L7_268811

function L7_268811(A0_268827)
  local L2_268828 = A0_268827.tab.on_get_fake_click, A0_268827.tab, A0_268827
  L2_268828(A0_268827.tab, A0_268827)
  local L3_268829 = A0_268827.tab
end

L6_268810.on_btn_click = L7_268811
return L6_268810
