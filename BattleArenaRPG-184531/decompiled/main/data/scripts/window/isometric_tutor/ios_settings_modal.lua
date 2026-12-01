local L0_267208 = require, "utils.common"
local L0_267208, L1_267209 = L0_267208("utils.common"), "utils.common"
L1_267209 = require
local L1_267209, L2_267210 = L1_267209("window.settings.ios_settings_modal"), "window.settings.ios_settings_modal"
L2_267210 = require
local L2_267210, L3_267211 = L2_267210("model.defs"), "model.defs"
L3_267211 = require
L3_267211 = L3_267211("ui.actions")
local L4_267212 = L0_267208.class, L1_267209
local L4_267212, L5_267213 = L4_267212(L1_267209), L1_267209
L4_267212.name = "ios_settings_modal_tutorial"

function L5_267213(A0_267214, A1_267215, A2_267216, A3_267217)
  local L4_267218 = L3_267211.need_more_gems_tutorial, {
    text_format = TRSTR["settings.need_gems_for_change_name"]
  }
  local L8_267222 = {
    text_format = TRSTR["settings.need_gems_for_change_name"]
  }
  L8_267222.suffix = L0_267208.format({
    TRSTR["settings.need_gems_for_change_name.suffix"],
    prev_name = A1_267215,
    new_name = A2_267216
  })
  L8_267222.cost = L2_267210.settings.name_change_cost
  L8_267222.wait_callback = A3_267217
  L4_267218(L8_267222)
end

L4_267212.show_need_gems_wnd = L5_267213
return L4_267212
