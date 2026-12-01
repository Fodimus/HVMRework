local L0_84555, L4_84559 = require, "client.context"
L0_84555 = L0_84555(L4_84559)
L4_84559 = require
local L4_84559, L2_84557 = L4_84559("ui.scene_manager"), "ui.scene_manager"
L2_84557 = require
local L2_84557, L3_84558 = L2_84557("utils.common"), "utils.common"
L3_84558 = L2_84557.class
local L5_84560 = require("client.actions.action_base")
L3_84558 = L3_84558(L5_84560, require("client.actions.action_base"))

function L5_84560(A0_84561)
  local L2_84562 = L3_84558.baseclass._init, A0_84561, "pve_boss"
  L2_84562(A0_84561, "pve_boss")
  local L3_84563 = A0_84561
end

L3_84558._init = L5_84560

function L5_84560(A0_84564)
  local L1_84565 = L3_84558.baseclass.get, A0_84564
  local L1_84565, L2_84566 = L1_84565(A0_84564), A0_84564
  L2_84566 = L1_84565.active
  if not L2_84566 then
    return L1_84565
  end
  L2_84566 = L0_84555.instance
  local L3_84567 = L2_84566:server_time()
  if not L2_84566.model.bosses:is_available() then
    L1_84565.active = false
    L1_84565.start_at = nil
  end
  local L4_84568, L5_84569 = L2_84566.model.bosses.get_active, L2_84566.model.bosses, L3_84567
  local L4_84568, L6_84570 = L4_84568(L5_84569, L3_84567), L3_84567
  if not L4_84568 then
    L1_84565.active = false
    L1_84565.start_at = nil
  end
  return L1_84565
end

L3_84558.get = L5_84560

function L5_84560(A0_84571)
  if A0_84571:get().active then
    local L3_84572, L4_84573 = A0_84571:get(), L1_84556:present("CampaignScene"), L1_84556:present("CampaignScene"):open_boss_chapter()
  end
end

L3_84558.on_click = L5_84560
return L3_84558
