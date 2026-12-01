local L0_210362 = require, "utils.common"
local L0_210362, L1_210363 = L0_210362("utils.common"), "utils.common"
L1_210363 = require
local L1_210363, L2_210364 = L1_210363("ui.utils"), "ui.utils"
L2_210364 = require
local L2_210364, L3_210365 = L2_210364("client.context"), "client.context"
L3_210365 = require
local L3_210365, L4_210366 = L3_210365("model.defs"), "model.defs"
L4_210366 = require
L4_210366 = L4_210366("window.actions.military_missions.end_modal")
local L5_210367 = L0_210362.class, L4_210366
local L5_210367, L6_210368 = L5_210367(L4_210366), L4_210366
L5_210367.name = "hero_event_end"

function L6_210368(A0_210369)
  L5_210367.baseclass._init(A0_210369)
  local L2_210370 = L5_210367.baseclass._init
  A0_210369._action = "hero_event"
end

L5_210367._init = L6_210368

function L6_210368(A0_210371)
  local L1_210372, L2_210373
  L1_210372 = L2_210364.instance
  L2_210373 = L1_210372.model
  L2_210373 = L2_210373.actions
  L2_210373 = L2_210373[A0_210371._action]
  local L3_210374 = L2_210373:get_last_active_def()
  local L4_210375, L5_210376 = A0_210371.root.findWidget, A0_210371.root, "window_caption"
  local L4_210375, L6_210377 = L4_210375(L5_210376, "window_caption"), "window_caption"
  L5_210376 = TRSTR
  L5_210376 = L5_210376["titans_pve.lock_event_finished"]
  L4_210375.caption = L5_210376
  if L3_210374 then
    L5_210376 = L3_210374.from
    L5_210376 = L5_210376 + 1
    L6_210377 = TRSTR
    L6_210377 = L6_210377["action.hero_event_" .. L3_210374.reskin .. ".title"]
    L4_210375.caption = L6_210377
    L6_210377 = "icon_pass_common"
    local L7_210378 = L2_210373.get_pass, L2_210373, L5_210376
    L7_210378 = L7_210378(L2_210373, L5_210376)
    if L7_210378 == L3_210365.hero_event_settings.advanced_pass_donate_id then
      L6_210377 = "icon_pass_advanced"
    elseif L7_210378 then
      L6_210377 = "icon_pass"
    end
    local L8_210379 = A0_210371.root.findWidget, A0_210371.root, "pass_icon"
    L8_210379 = L8_210379(A0_210371.root, "pass_icon")
    local L15_210386 = application.resources.GetDelayedImage, application.resources, "gamedata/art/hero_event/" .. L3_210374.reskin .. "/" .. L6_210377 .. ".nxi"
    L15_210386 = L15_210386(application.resources, "gamedata/art/hero_event/" .. L3_210374.reskin .. "/" .. L6_210377 .. ".nxi")
    L8_210379.image = L15_210386
    L15_210386 = A0_210371.root
    L15_210386 = L15_210386.findWidget
    local L10_210381 = L15_210386, "caption_container"
    L15_210386 = L15_210386(L10_210381, "caption_container")
    L10_210381 = L1_210363.center_widgets_in_container_h
    local L11_210382 = L15_210386, {L8_210379, L4_210375}
    local L12_210383 = {L8_210379, L4_210375}, L8_210379
    local L14_210385 = L8_210379
    L14_210385 = 0
    L10_210381(L11_210382, L12_210383, L14_210385)
  end
end

L5_210367.setup_window = L6_210368
return L5_210367
