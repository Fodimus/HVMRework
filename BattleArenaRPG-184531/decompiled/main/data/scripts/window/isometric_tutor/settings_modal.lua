local L0_267476 = require, "utils.common"
local L0_267476, L1_267477 = L0_267476("utils.common"), "utils.common"
L1_267477 = require
local L1_267477, L2_267478 = L1_267477("window.settings.settings_modal"), "window.settings.settings_modal"
L2_267478 = require
local L2_267478, L3_267479 = L2_267478("model.defs"), "model.defs"
L3_267479 = require
L3_267479 = L3_267479("ui.actions")
local L4_267480 = L0_267476.class, L1_267477
local L4_267480, L5_267481 = L4_267480(L1_267477), L1_267477
L4_267480.name = "settings_modal_tutorial"

function L5_267481(A0_267482, A1_267483, A2_267484, A3_267485)
  local L4_267486 = L3_267479.need_more_gems_tutorial, {
    text_format = TRSTR["settings.need_gems_for_change_name"]
  }
  local L8_267490 = {
    text_format = TRSTR["settings.need_gems_for_change_name"]
  }
  L8_267490.suffix = L0_267476.format({
    TRSTR["settings.need_gems_for_change_name.suffix"],
    prev_name = A1_267483,
    new_name = A2_267484
  })
  L8_267490.cost = L2_267478.settings.name_change_cost
  L8_267490.wait_callback = A3_267485
  L4_267486(L8_267490)
end

L4_267480.show_need_gems_wnd = L5_267481
return L4_267480
