local L0_254408 = require, "utils.common"
local L0_254408, L1_254409 = L0_254408("utils.common"), "utils.common"
L1_254409 = require
local L1_254409, L2_254410 = L1_254409("ui.utils"), "ui.utils"
L2_254410 = require
local L2_254410, L3_254411 = L2_254410("client.context"), "client.context"
L3_254411 = require
local L3_254411, L4_254412 = L3_254411("model.defs"), "model.defs"
L4_254412 = require
L4_254412 = L4_254412("window.actions.military_missions.end_modal")
local L5_254413 = L0_254408.class, L4_254412
local L5_254413, L6_254414 = L5_254413(L4_254412), L4_254412
L5_254413.name = "festive_event_end"

function L6_254414(A0_254415)
  L5_254413.baseclass._init(A0_254415)
  local L2_254416 = L5_254413.baseclass._init
  A0_254415._action = "festive_event"
end

L5_254413._init = L6_254414

function L6_254414(A0_254417)
  local L1_254418, L2_254419
  L1_254418 = L2_254410.instance
  L2_254419 = L1_254418.model
  L2_254419 = L2_254419.actions
  L2_254419 = L2_254419[A0_254417._action]
  local L3_254420 = L2_254419:get_last_active_def()
  local L4_254421, L5_254422 = A0_254417.root.findWidget, A0_254417.root, "window_caption"
  local L4_254421, L6_254423 = L4_254421(L5_254422, "window_caption"), "window_caption"
  L5_254422 = TRSTR
  L5_254422 = L5_254422["titans_pve.lock_event_finished"]
  L4_254421.caption = L5_254422
  if L3_254420 then
    L5_254422 = L3_254420.start_at
    L5_254422 = L5_254422 + 1
    L6_254423 = TRSTR
    L6_254423 = L6_254423["action.festive_event_" .. L3_254420.reskin .. ".title"]
    L4_254421.caption = L6_254423
    L6_254423 = "icon_pass_common"
    local L7_254424 = L2_254419.get_pass, L2_254419, L5_254422
    L7_254424 = L7_254424(L2_254419, L5_254422)
    if L7_254424 == L3_254411.festive_event_settings.legend_pass_donate_id then
      L6_254423 = "icon_pass_legend"
    elseif L7_254424 == L3_254411.festive_event_settings.advanced_pass_donate_id then
      L6_254423 = "icon_pass_advanced"
    elseif L7_254424 then
      L6_254423 = "icon_pass"
    end
    local L8_254425 = A0_254417.root.findWidget, A0_254417.root, "pass_icon"
    L8_254425 = L8_254425(A0_254417.root, "pass_icon")
    local L15_254432 = application.resources.GetDelayedImage, application.resources, "gamedata/art/festive_event/" .. L3_254420.reskin .. "/" .. L6_254423 .. ".nxi"
    L15_254432 = L15_254432(application.resources, "gamedata/art/festive_event/" .. L3_254420.reskin .. "/" .. L6_254423 .. ".nxi")
    L8_254425.image = L15_254432
    L15_254432 = A0_254417.root
    L15_254432 = L15_254432.findWidget
    local L10_254427 = L15_254432, "caption_container"
    L15_254432 = L15_254432(L10_254427, "caption_container")
    L10_254427 = L1_254409.center_widgets_in_container_h
    local L11_254428 = L15_254432, {L8_254425, L4_254421}
    local L12_254429 = {L8_254425, L4_254421}, L8_254425
    local L14_254431 = L8_254425
    L14_254431 = 0
    L10_254427(L11_254428, L12_254429, L14_254431)
  end
end

L5_254413.setup_window = L6_254414
return L5_254413
