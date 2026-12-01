local L0_267240 = require, "utils.common"
local L0_267240, L1_267241 = L0_267240("utils.common"), "utils.common"
L1_267241 = require
L1_267241 = L1_267241("ui.modal_base")
local L2_267242 = L0_267240.class, L1_267241
local L2_267242, L3_267243 = L2_267242(L1_267241), L1_267241
L2_267242.name = "isometric_quest_battle_pause"

function L3_267243(A0_267244, A1_267245, A2_267246)
  L2_267242.baseclass._init(A0_267244)
  local L4_267247 = L2_267242.baseclass._init
  A0_267244.model = A1_267245
  A0_267244.allow_cancel = A2_267246
  A0_267244.layout = "ui/actions/depths_chaos/battle_pause.layout"
end

L2_267242._init = L3_267243

function L3_267243(A0_267248, ...)
  L2_267242.baseclass.on_show(A0_267248)
  A0_267248:setup_pause_window()
  local L2_267249 = A0_267248.setup_pause_window
end

L2_267242.on_show = L3_267243

function L3_267243(A0_267250)
  A0_267250.root:findWidget("wnd_caption").caption = TRSTR["isometric_quest.pause_window.caption"]
  A0_267250.root:findWidget("continue").caption = TRSTR["isometric_quest.pause_continue.caption"]
  local L1_267251, L2_267252 = A0_267250.root.findWidget, A0_267250.root, "retire"
  local L1_267251, L3_267253 = L1_267251(L2_267252, "retire"), "retire"
  L2_267252 = TRSTR
  L2_267252 = L2_267252["isometric_quest.pause_retire.caption"]
  L1_267251.caption = L2_267252
end

L2_267242.setup_pause_window = L3_267243

function L3_267243(A0_267254, ...)
  A0_267254.continue = true
  A0_267254:close()
  local L1_267255, L2_267256 = A0_267254.close, A0_267254
end

L2_267242.on_continue_MouseButtonClick = L3_267243

function L3_267243(A0_267257)
  A0_267257.continue = true
  A0_267257:close()
  local L1_267258, L2_267259 = A0_267257.close, A0_267257
end

L2_267242.on_window_close_pressed = L3_267243

function L3_267243(A0_267260)
  L2_267242.baseclass.on_close(A0_267260)
  local L2_267261 = L2_267242.baseclass.on_close
end

L2_267242.on_close = L3_267243

function L3_267243(A0_267262, ...)
  if not A0_267262.allow_cancel then
    return
  else
    A0_267262.continue = false
    A0_267262:close()
    local L2_267263 = A0_267262.close
  end
end

L2_267242.on_retire_MouseButtonClick = L3_267243
return L2_267242
