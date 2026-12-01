local L0_200151 = require, "utils.common"
local L0_200151, L1_200152 = L0_200151("utils.common"), "utils.common"
L1_200152 = require
local L1_200152, L2_200153 = L1_200152("ui.utils"), "ui.utils"
L2_200153 = require
local L2_200153, L3_200154 = L2_200153("client.context"), "client.context"
L3_200154 = require
L3_200154 = L3_200154("window.actions.military_missions.end_modal")
local L4_200155 = L0_200151.class, L3_200154
local L4_200155, L5_200156 = L4_200155(L3_200154), L3_200154
L4_200155.name = "depths_chaos_end"

function L5_200156(A0_200157)
  L4_200155.baseclass._init(A0_200157)
  local L2_200158 = L4_200155.baseclass._init
  A0_200157._action = "depths_chaos"
end

L4_200155._init = L5_200156

function L5_200156(A0_200159)
  local L1_200160, L2_200161
  L1_200160 = L2_200153.instance
  L2_200161 = L1_200160.model
  L2_200161 = L2_200161.depths_chaos
  local L3_200162 = L2_200161:get_last_active_def()
  local L4_200163, L5_200164 = A0_200159.root.findWidget, A0_200159.root, "window_caption"
  local L4_200163, L6_200165 = L4_200163(L5_200164, "window_caption"), "window_caption"
  L5_200164 = TRSTR
  L5_200164 = L5_200164["titans_pve.lock_event_finished"]
  L4_200163.caption = L5_200164
  if L3_200162 then
    L5_200164 = L3_200162.from
    L5_200164 = L5_200164 + 1
    L6_200165 = TRSTR
    L6_200165 = L6_200165["action.depths_chaos_common.title"]
    L4_200163.caption = L6_200165
    L6_200165 = "icon_pass_common"
    local L7_200166 = L2_200161.get_pass, L2_200161, L5_200164
    L7_200166 = L7_200166(L2_200161, L5_200164)
    if L7_200166 then
      L6_200165 = "icon_pass_" .. L7_200166
    end
    local L8_200167 = A0_200159.root.findWidget, A0_200159.root, "pass_icon"
    L8_200167 = L8_200167(A0_200159.root, "pass_icon")
    L8_200167.image = application.resources:GetDelayedImage("gamedata/art/depths_chaos/common/" .. L6_200165 .. ".nxi")
    local L9_200168, L10_200169 = A0_200159.root.findWidget, A0_200159.root, "caption_container"
    L9_200168 = L9_200168(L10_200169, "caption_container")
    L10_200169 = L1_200152.center_widgets_in_container_h
    local L11_200170 = L9_200168, {L8_200167, L4_200163}
    local L12_200171 = {L8_200167, L4_200163}, L8_200167
    local L14_200173 = L8_200167
    L14_200173 = 0
    L10_200169(L11_200170, L12_200171, L14_200173)
  end
end

L4_200155.setup_window = L5_200156

function L5_200156(A0_200174, A1_200175)
  local L2_200176, L3_200177
  L2_200176 = L2_200153.instance
  L2_200176 = L2_200176.model
  L2_200176 = L2_200176.depths_chaos
  L3_200177 = L2_200176.state
  L3_200177 = L3_200177.season_id
  return L3_200177
end

L4_200155.get_action_season_id = L5_200156
return L4_200155
