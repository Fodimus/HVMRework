local L0_284991, L3_284994 = require, "window.settings.settings_modal"
L0_284991 = L0_284991(L3_284994)
L3_284994 = require
local L3_284994, L2_284993 = L3_284994("window.settings.ios_settings_modal"), "window.settings.ios_settings_modal"
L2_284993 = {}

function L2_284993.show_setting_modal()
  local L1_284995 = require("client.social"), require("client.social").get_social, "apple"
  if require("client.social").get_social("apple") then
  else
    local L2_284996, L3_284997 = require("client.social").get_social("apple"), L0_284991():show()
  end
end

return L2_284993
