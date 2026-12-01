local L0_106277 = require, "utils.common"
local L0_106277, L1_106278 = L0_106277("utils.common"), "utils.common"
L1_106278 = require
local L1_106278, L2_106279 = L1_106278("map.shared_building"), "map.shared_building"
L2_106279 = require
local L2_106279, L3_106280 = L2_106279("client.context"), "client.context"
L3_106280 = require
L3_106280 = L3_106280("client.utils")
local L4_106281 = L0_106277.class, L1_106278
local L4_106281, L5_106282 = L4_106281(L1_106278), L1_106278

function L5_106282(A0_106283, ...)
  local L1_106284, L2_106285, L3_106286
  L1_106284 = L4_106281.baseclass
  L1_106284 = L1_106284._init
  L2_106285 = A0_106283
  L3_106286 = ...
  L1_106284(L2_106285, L3_106286)
end

L4_106281._init = L5_106282

function L5_106282(A0_106287, ...)
  L4_106281.baseclass.update_visual(A0_106287)
  local L1_106288 = A0_106287:check_updated()
  local L2_106289, L3_106290 = A0_106287.change_state, A0_106287, L1_106288
  L2_106289(L3_106290, L1_106288)
  local L4_106291 = L1_106288
end

L4_106281.update_visual = L5_106282

function L5_106282(A0_106292, A1_106293)
  A0_106292:set_notification(A1_106293)
  local L4_106294 = A0_106292.set_notification
end

L4_106281.change_state = L5_106282

function L5_106282(A0_106295)
  local L1_106296, L2_106297, L3_106298 = L3_106280.titan_chest_check()
  if L1_106296 then
    A0_106295._next_update = nil
    L3_106298 = true
    return L3_106298
  else
    A0_106295._next_update = L2_106297
  end
  L3_106298 = false
  return L3_106298
end

L4_106281.check_updated = L5_106282

function L5_106282(A0_106299)
  local L1_106300
  L1_106300 = L2_106279.instance
  local L2_106301 = L1_106300:server_time()
  if A0_106299._next_update and L2_106301 >= A0_106299._next_update then
    local L3_106302 = A0_106299:check_updated()
    local L4_106303, L5_106304 = A0_106299.change_state, A0_106299, L3_106302
    L4_106303(L5_106304, L3_106302)
    local L6_106305 = L3_106302
  end
end

L4_106281.check_update_state = L5_106282

function L5_106282(A0_106306)
  local L1_106307
  L1_106307 = {}
  L1_106307.x = -280
  L1_106307.y = 81
  L1_106307.width = 180
  L1_106307.height = 120
  return L1_106307
end

L4_106281.get_delay_rect = L5_106282
return L4_106281
