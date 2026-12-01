local L0_106492 = require, "utils.common"
local L0_106492, L1_106493 = L0_106492("utils.common"), "utils.common"
L1_106493 = require
local L1_106493, L2_106494 = L1_106493("map.shared_building"), "map.shared_building"
L2_106494 = require
L2_106494 = L2_106494("client.context")
local L3_106495 = L0_106492.class, L1_106493
local L3_106495, L4_106496 = L3_106495(L1_106493), L1_106493

function L4_106496(A0_106497, ...)
  local L1_106498, L2_106499, L3_106500
  L1_106498 = L3_106495.baseclass
  L1_106498 = L1_106498._init
  L2_106499 = A0_106497
  L3_106500 = ...
  L1_106498(L2_106499, L3_106500)
end

L3_106495._init = L4_106496

function L4_106496(A0_106501, ...)
  L3_106495.baseclass.update_visual(A0_106501)
  local L1_106502 = A0_106501:check_updated()
  local L2_106503, L3_106504 = A0_106501.change_state, A0_106501, L1_106502
  L2_106503(L3_106504, L1_106502)
  local L4_106505 = L1_106502
end

L3_106495.update_visual = L4_106496

function L4_106496(A0_106506, A1_106507)
  A0_106506:set_notification(A1_106507)
  local L4_106508 = A0_106506.set_notification
end

L3_106495.change_state = L4_106496

function L4_106496(A0_106509)
  local L1_106510
  L1_106510 = L2_106494.instance
  local L2_106511, L3_106512 = L1_106510:server_time(), L1_106510
  L3_106512 = L1_106510.model
  L3_106512 = L3_106512.shop_titans
  local L4_106513, L5_106514 = L3_106512.need_refresh, L3_106512, L2_106511
  local L4_106513, L5_106514, L6_106515 = L4_106513(L5_106514, L2_106511)
  if L4_106513 then
    A0_106509._next_update = nil
    L6_106515 = true
    return L6_106515
  else
    A0_106509._next_update = L5_106514
  end
  L6_106515 = false
  return L6_106515
end

L3_106495.check_updated = L4_106496

function L4_106496(A0_106516)
  local L1_106517
  L1_106517 = L2_106494.instance
  local L2_106518 = L1_106517:server_time()
  if A0_106516._next_update and L2_106518 >= A0_106516._next_update then
    local L3_106519 = A0_106516:check_updated()
    local L4_106520, L5_106521 = A0_106516.change_state, A0_106516, L3_106519
    L4_106520(L5_106521, L3_106519)
    local L6_106522 = L3_106519
  end
end

L3_106495.check_update_state = L4_106496

function L4_106496(A0_106523)
  local L1_106524
  L1_106524 = {}
  L1_106524.x = 370
  L1_106524.y = -50
  L1_106524.width = 230
  L1_106524.height = 130
  return L1_106524
end

L3_106495.get_delay_rect = L4_106496
return L3_106495
