local L0_82907, L4_82911 = require, "client.context"
L0_82907 = L0_82907(L4_82911)
L4_82911 = require
local L4_82911, L2_82909 = L4_82911("utils.common"), "utils.common"
L2_82909 = require
local L2_82909, L3_82910 = L2_82909("utils.time"), "utils.time"
L3_82910 = L4_82911.class
local L5_82912 = require("client.actions.action_btn")
L3_82910 = L3_82910(L5_82912, require("client.actions.action_btn"))

function L5_82912(A0_82913, A1_82914, A2_82915)
  local L3_82916, L4_82917 = A0_82913._layout.findWidget, A0_82913._layout, "image"
  L3_82916 = L3_82916(L4_82917, "image")
  L4_82917 = L0_82907.instance
  local L5_82918 = L4_82917.model.season_battle:get_my_pass_level()
  local L6_82919 = "season_battle/icon_", L5_82918
  L6_82919 = L6_82919 .. L5_82918 .. "_pass_action.nxi"
  local L7_82920 = L3_82916.findSkinWidget, L3_82916, "icon"
  L7_82920 = L7_82920(L3_82916, "icon")
  L7_82920.image = application.resources:GetDelayedImage("gamedata/art/" .. L6_82919)
  L7_82920 = A1_82914.end_at
  if L7_82920 then
    L7_82920 = A1_82914.end_at
    L7_82920 = A1_82914.end_at
    L7_82920 = A2_82915 < L7_82920 and L7_82920 - A2_82915
  end
  A0_82913._progress_label.caption = L7_82920 and L2_82909.timediff_tostring(L7_82920) or ""
  local L8_82921 = A0_82913._layout.findWidget, A0_82913._layout, "notification"
  L8_82921 = L8_82921(A0_82913._layout, "notification")
  if L8_82921 then
    L8_82921.visible = A1_82914.need_notification
  end
  if A0_82913._info.additional_gui_update then
    local L9_82922, L10_82923 = A0_82913._info.additional_gui_update, A0_82913._info, A0_82913._layout
    local L11_82924 = A0_82913._layout, A1_82914
    L9_82922(L10_82923, L11_82924, A1_82914)
    local L12_82925 = A1_82914
  end
end

L3_82910.update = L5_82912
return L3_82910
