local L0_267469, L3_267472 = require, "window.isometric_tutor.settings_modal"
L0_267469 = L0_267469(L3_267472)
L3_267472 = require
local L3_267472, L2_267471 = L3_267472("window.isometric_tutor.ios_settings_modal"), "window.isometric_tutor.ios_settings_modal"
L2_267471 = {}

function L2_267471.show_setting_modal()
  local L1_267473 = require("client.social"), require("client.social").get_social, "apple"
  if require("client.social").get_social("apple") then
  else
    local L2_267474, L3_267475 = require("client.social").get_social("apple"), L0_267469():show()
  end
end

return L2_267471
