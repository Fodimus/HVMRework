local L0_194917, L3_194920 = require, "loader.version"
L0_194917 = L0_194917(L3_194920)
L3_194920 = require
local L3_194920, L2_194919 = L3_194920("loader.remote_files"), "loader.remote_files"
L2_194919 = {}

function L2_194919.get_update_url()
  local L0_194921, L1_194922
  L0_194921 = L1_194918.content_platform_config
  L1_194922 = L0_194921.update_url
  return L1_194922
end

function L2_194919.redirect_to_update(A0_194923)
  local L1_194924 = L2_194919.get_update_url()
  if L1_194924 and L1_194924 ~= "" then
    local L2_194925, L3_194926 = application.app.OpenURL, application.app, L1_194924
    L2_194925(L3_194926, L1_194924)
    local L4_194927 = L1_194924
  end
end

return L2_194919
