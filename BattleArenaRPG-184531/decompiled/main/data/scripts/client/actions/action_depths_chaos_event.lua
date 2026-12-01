local L0_83410, L5_83415 = require, "utils.common"
L0_83410 = L0_83410(L5_83415)
L5_83415 = require
local L5_83415, L2_83412 = L5_83415("client.context"), "client.context"
L2_83412 = require
local L2_83412, L3_83413 = L2_83412("model.defs"), "model.defs"
L3_83413 = require
local L3_83413, L4_83414 = L3_83413("window.actions.depths_chaos.quest_pass_panel"), "window.actions.depths_chaos.quest_pass_panel"
L4_83414 = L0_83410.class
local L6_83416 = require("client.actions.action_base")
L4_83414 = L4_83414(L6_83416, require("client.actions.action_base"))

function L6_83416(A0_83417)
  local L2_83418 = L4_83414.baseclass._init, A0_83417, "depths_chaos_event"
  L2_83418(A0_83417, "depths_chaos_event")
  local L3_83419 = A0_83417
end

L4_83414._init = L6_83416

function L6_83416(A0_83420)
  local L1_83421
  L1_83421 = L1_83411.instance
  local L2_83422, L3_83423 = L1_83421:server_time(), L1_83421
  L3_83423 = L1_83421.model
  L3_83423 = L3_83423.depths_chaos_event
  local L4_83424, L5_83425 = L3_83423.get_info, L3_83423, L2_83422
  L4_83424 = L4_83424(L5_83425, L2_83422)
  L5_83425 = L4_83424.def
  if not L4_83424.active then
    if not L1_83421.model.actions.depths_chaos:check_level() then
      return L4_83424
    end
    local L11_83431 = L1_83421.model.actions.depths_chaos, L1_83421.model.actions.depths_chaos:get_next_start(L2_83422)
    L5_83425 = L1_83421.model.actions.depths_chaos:get_next_start(L2_83422) and L3_83423:get_def(L1_83421.model.actions.depths_chaos:get_next_start(L2_83422))
    if (L5_83425 and L5_83425.announcement or 0) <= 0 or L2_83422 < L1_83421.model.actions.depths_chaos:get_next_start(L2_83422) - (L5_83425 and L5_83425.announcement or 0) then
      return L4_83424
    end
    L4_83424.start_at, L4_83424.current_season = L1_83421.model.actions.depths_chaos:get_next_start(L2_83422)
  end
  L11_83431 = L0_83410.wraptable
  L11_83431 = L11_83431(L2_83412.actions.by_name.depths_chaos, {
    announcement = L5_83425.announcement or 0
  })
  L4_83424.def = L11_83431
  L11_83431 = L4_83424.active
  if L11_83431 then
    L11_83431 = L3_83413.get_owned_pass_index
    L11_83431 = L11_83431(L2_83422)
    if L11_83431 then
      goto lbl_65
    end
  end
  L11_83431 = "default"
  ::lbl_65::
  local L7_83427 = "depths_chaos_quests/icon_pass_", L11_83431
  local L8_83428 = L11_83431, ".nxi"
  local L7_83427, L9_83429 = L7_83427 .. L8_83428 .. ".nxi", ".nxi"
  L4_83424.icon = L7_83427
  L7_83427 = TRSTR
  L7_83427 = L7_83427["depths_chaos_event.event_title"]
  L4_83424.override_title = L7_83427
  L7_83427 = TRSTR
  L7_83427 = L7_83427["depths_chaos_event.event_descr"]
  L4_83424.override_text = L7_83427
  return L4_83424
end

L4_83414.get = L6_83416

function L6_83416(A0_83432)
  if not A0_83432:get().active then
    return
  end
  local L1_83433 = require("window.actions.depths_chaos.general_modal")()
  L1_83433:show()
  local L2_83434, L3_83435 = L1_83433.show, L1_83433
  L2_83434 = L1_83433.closed
  if L2_83434 then
    return
  end
  L3_83435 = L1_83433
  L2_83434 = L1_83433.on_event_MouseButtonClick
  local L4_83436, L5_83437 = L1_83433.root.findWidget, L1_83433.root, "event"
  local L4_83436, L5_83437, L6_83438 = L4_83436(L5_83437, "event")
  L2_83434(L3_83435, L4_83436, L5_83437, L6_83438)
end

L4_83414.on_click = L6_83416
return L4_83414
