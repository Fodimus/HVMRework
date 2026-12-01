local L0_274380 = require, "utils.common"
local L0_274380, L1_274381 = L0_274380("utils.common"), "utils.common"
L1_274381 = require
local L1_274381, L2_274382 = L1_274381("window.chest.chest_info_base_modal"), "window.chest.chest_info_base_modal"
L2_274382 = require
L2_274382 = L2_274382("client.context")
local L3_274383 = L0_274380.class, L1_274381
local L3_274383, L4_274384 = L3_274383(L1_274381), L1_274381
L3_274383.name = "video_chest_info"

function L4_274384(A0_274385, A1_274386)
  L3_274383.baseclass._init(A0_274385, A1_274386)
  A0_274385.layout = "ui/chest_info/window.layout"
  local L2_274387 = L2_274382.instance:server_time()
  local L3_274388, L4_274389 = L2_274382.instance.model.user.pvp_arena.get_current_league_level, L2_274382.instance.model.user.pvp_arena, L2_274387
  local L3_274388, L4_274389, L5_274390 = L3_274388(L4_274389, L2_274387)
  A0_274385.level = L4_274389
  A0_274385.league = L3_274388
end

L3_274383._init = L4_274384

function L4_274384(A0_274391)
  A0_274391.root:findWidget("default_bottom").visible = false
  A0_274391.root:findWidget("ad_bottom").visible = false
  local L1_274392, L2_274393 = A0_274391.root.findWidget, A0_274391.root, "item_container"
  L1_274392 = L1_274392(L2_274393, "item_container")
  L2_274393 = {L3_274394, L4_274395}
  local L3_274394 = A0_274391.root.findWidget, A0_274391.root, "item_container"
  L3_274394 = L3_274394(A0_274391.root, "item_container")
  L3_274394 = L3_274394.width
  local L4_274395, L5_274396 = A0_274391.root.findWidget, A0_274391.root, "item_container"
  local L4_274395, L6_274397 = L4_274395(L5_274396, "item_container"), "item_container"
  L4_274395 = L4_274395.height
  L4_274395 = L4_274395 + 30
  L1_274392.size = L2_274393
end

L3_274383.setup_window = L4_274384
return L3_274383
