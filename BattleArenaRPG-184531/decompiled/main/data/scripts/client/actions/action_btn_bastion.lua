local L0_82838, L5_82843 = require, "client.context"
L0_82838 = L0_82838(L5_82843)
L5_82843 = require
local L5_82843, L2_82840 = L5_82843("utils.common"), "utils.common"
L2_82840 = require
local L2_82840, L3_82841 = L2_82840("model.defs"), "model.defs"
L3_82841 = require
local L3_82841, L4_82842 = L3_82841("utils.time"), "utils.time"
L4_82842 = L5_82843.class
local L6_82844 = require("client.actions.action_btn")
L4_82842 = L4_82842(L6_82844, require("client.actions.action_btn"))

function L6_82844(A0_82845, A1_82846)
  local L5_82850 = L4_82842.baseclass.set_pos
  local L3_82848 = A0_82845, A1_82846
  L5_82850(L3_82848, A1_82846)
  local L4_82849 = A1_82846
  L5_82850 = A0_82845._status_bubble
  if L5_82850 then
    L5_82850 = A0_82845._status_bubble
    L3_82848 = {
      L4_82849,
      A0_82845._layout.position.top - 1
    }
    L4_82849 = A0_82845._layout
    L4_82849 = L4_82849.position
    L4_82849 = L4_82849.left
    L4_82849 = L4_82849 - 4
    L5_82850.position = L3_82848
  end
end

L4_82842.set_pos = L6_82844

function L6_82844(A0_82851, A1_82852, A2_82853)
  local L3_82854, L4_82855
  L3_82854 = L0_82838.instance
  L3_82854 = L3_82854.bastion
  L4_82855 = A0_82851._layout
  local L5_82856 = L4_82855:findWidget("image").findSkinWidget, L4_82855:findWidget("image"), "icon"
  L5_82856 = L5_82856(L4_82855:findWidget("image"), "icon")
  local L6_82857, L7_82858 = L4_82855.findWidget, L4_82855, "notification"
  L6_82857 = L6_82857(L7_82858, "notification")
  L7_82858 = A0_82851._progress_label
  local L8_82859, L9_82860 = L3_82854.get_current_season_id, L3_82854, A2_82853
  L8_82859, L9_82860 = L8_82859(L9_82860, A2_82853)
  local L10_82861, L11_82862 = L0_82838.instance.model.bastion.has_pass, L0_82838.instance.model.bastion, A2_82853
  L10_82861 = L10_82861(L11_82862, A2_82853)
  if L10_82861 then
    L11_82862 = "gold"
    if L11_82862 then
      goto lbl_29
    end
  end
  L11_82862 = "common"
  ::lbl_29::
  if L9_82860 ~= "" then
    L9_82860 = "_" .. L9_82860
  end
  local L12_82863, L13_82864 = application.resources.GetDelayedImage, application.resources, "gamedata/art/bastion/icon_"
  local L12_82863, L14_82865 = L12_82863(L13_82864, "gamedata/art/bastion/icon_" .. L11_82862 .. L9_82860 .. ".nxi"), "gamedata/art/bastion/icon_" .. L11_82862 .. L9_82860 .. ".nxi"
  L5_82856.image = L12_82863
  L12_82863 = false
  L13_82864 = ""
  L14_82865 = nil
  L7_82858.caption = ""
  if L3_82854:is_active() then
    if L3_82854:is_completed() then
      L7_82858.caption = TRSTR["action.tournament.get_reward"]
      A1_82852.need_notification = true
    elseif L3_82854:get_active_phase() then
      if L3_82854:get_model():get_phase_battle((L3_82854:get_active_phase())) then
        L12_82863 = true
        L13_82864 = "already_attacked"
      else
        L12_82863 = true
        L14_82865, L13_82864 = L3_82854:get_active_phase(), "can_attack"
        A1_82852.need_notification = true
      end
    end
  elseif L3_82854:is_requested() then
    L7_82858.caption = TRSTR["action.tournament.searching_for_opponent"]
  else
    L7_82858.caption = A1_82852.end_at and A2_82853 < A1_82852.end_at and A1_82852.end_at - A2_82853 and L3_82841.timediff_tostring(A1_82852.end_at and A2_82853 < A1_82852.end_at and A1_82852.end_at - A2_82853) or ""
  end
  L6_82857.visible = A1_82852.need_notification
  local L15_82866, L16_82867 = A0_82851.show_status_bubble, A0_82851, L12_82863
  local L17_82868 = L12_82863, L13_82864
  local L18_82869 = L13_82864, L14_82865
  L15_82866(L16_82867, L17_82868, L18_82869, L14_82865)
  local L19_82870 = L14_82865
end

L4_82842.update = L6_82844

function L6_82844(A0_82871, A1_82872, A2_82873, A3_82874)
  local L4_82875
  L4_82875 = A0_82871._status_bubble
  L4_82875.visible = A1_82872
  if A2_82873 == A0_82871._status_prev and A3_82874 == A0_82871._args_prev then
    return
  else
    A0_82871._status_prev = A2_82873
    A0_82871._args_prev = A3_82874
  end
  if A1_82872 then
    local L5_82876 = L4_82875.findWidget, L4_82875, "check_mark"
    L5_82876 = L5_82876(L4_82875, "check_mark")
    local L6_82877, L7_82878 = L4_82875.findWidget, L4_82875, "status_text"
    local L6_82877, L8_82879 = L6_82877(L7_82878, "status_text"), "status_text"
    if A2_82873 == "can_attack" then
      L6_82877.caption = A3_82874
      L5_82876.visible = false
    elseif A2_82873 == "already_attacked" then
      L6_82877.caption = ""
      L5_82876.visible = true
    end
  end
end

L4_82842.show_status_bubble = L6_82844
return L4_82842
