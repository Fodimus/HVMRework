local L0_91430
L0_91430 = {}
local L1_91431 = require
local L1_91431, L2_91432 = L1_91431("loader.version"), "loader.version"
L2_91432 = require
local L2_91432, L3_91433 = L2_91432("client.context"), "client.context"
L3_91433 = require
local L3_91433, L4_91434 = L3_91433("loader.protocol"), "loader.protocol"
L4_91434 = require
local L4_91434, L5_91435 = L4_91434("utils.common"), "utils.common"

function L5_91435(A0_91436)
  local L1_91437, L2_91438
  L1_91437 = "https://links.baha.redbrixwall.com"
  L2_91438 = L2_91432.instance
  L2_91438 = L2_91438.server_env
  if L2_91438 and L2_91438 ~= "" and L2_91438 ~= "prod" then
    L1_91437 = require("loader.protocol").server
  end
  local L3_91439, L4_91440 = L3_91433.exec_route, L3_91433, "create_shortlink"
  L3_91439, L4_91440 = L3_91439(L4_91440, "create_shortlink", {
    data = A0_91436.data
  })
  if not L3_91439 or not L3_91439.shortlink_key then
    log.error("failed create_shortlink", L4_91434.tostring(L3_91439), L4_91434.tostring(L4_91440))
    return nil, L4_91440
  end
  local L5_91441 = L1_91437, A0_91436.landing
  L5_91441 = L5_91441 .. A0_91436.landing .. "?d=" .. L3_91439.shortlink_key
  local L6_91442, L7_91443 = application.app.ShareDeepLink, application.app, {
    text = A0_91436.text,
    url = L5_91441,
    src_rect = A0_91436.src_rect
  }
  local L9_91445 = {
    text = A0_91436.text,
    url = L5_91441,
    src_rect = A0_91436.src_rect
  }
  L6_91442(L7_91443, L9_91445)
end

L0_91430.share = L5_91435
return L0_91430
