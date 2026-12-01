local L0_101483 = require, "utils.common"
local L0_101483, L1_101484 = L0_101483("utils.common"), "utils.common"
L1_101484 = require
local L1_101484, L2_101485 = L1_101484("map.game_building"), "map.game_building"
L2_101485 = require
local L2_101485, L3_101486 = L2_101485("client.context"), "client.context"
L3_101486 = require
L3_101486 = L3_101486("utils.time")
local L4_101487 = L0_101483.class, L1_101484
local L4_101487, L5_101488 = L4_101487(L1_101484), L1_101484

function L5_101488(A0_101489, A1_101490, A2_101491)
  local L4_101492 = L4_101487.baseclass._init, A0_101489, A1_101490
  local L5_101493 = A0_101489, A1_101490, A2_101491
  L4_101492(L5_101493, A1_101490, A2_101491)
  local L6_101494 = A1_101490
end

L4_101487._init = L5_101488

function L5_101488(A0_101495)
  local L1_101496
  L1_101496 = L2_101485.instance
  local L2_101497 = L1_101496:server_time()
  local L3_101498, L4_101499 = L1_101496.model.assignments.have_pass, L1_101496.model.assignments, L2_101497
  L3_101498, L4_101499 = L3_101498(L4_101499, L2_101497)
  if L3_101498 then
    A0_101495._next_update = L4_101499
    A0_101495._skeleton.controller:StartAnimation("Loop", 0)
  else
    A0_101495._next_update = nil
    local L5_101500, L6_101501 = A0_101495._skeleton.controller.StartAnimation, A0_101495._skeleton.controller, "Idle"
    local L7_101502 = "Idle", 0
    L5_101500(L6_101501, L7_101502, 0)
    local L8_101503 = 0
  end
end

L4_101487.update_visible_state = L5_101488

function L5_101488(A0_101504, A1_101505)
  if A0_101504._skeleton then
    if A0_101504._next_update then
      A0_101504._skeleton.controller:StartAnimation("Loop", 0)
    else
      local L3_101506 = A0_101504._skeleton.controller.StartAnimation, A0_101504._skeleton.controller, "Idle"
      local L4_101507 = A0_101504._skeleton.controller, "Idle", 0
      L3_101506(L4_101507, "Idle", 0)
      local L5_101508 = "Idle"
    end
  end
end

L4_101487.update_animation = L5_101488

function L5_101488(A0_101509, ...)
  L4_101487.baseclass.update_visual(A0_101509)
  A0_101509:update_visible_state()
  A0_101509:check_update_state()
  local L2_101510 = A0_101509.check_update_state
end

L4_101487.update_visual = L5_101488

function L5_101488(A0_101511)
  local L1_101512
  L1_101512 = L2_101485.instance
  local L2_101513 = L1_101512:server_time()
  if A0_101511._next_update then
    if A0_101511.lbl then
      local L5_101516 = A0_101511.lbl, A0_101511.get_name, A0_101511, true
      local L6_101517 = A0_101511:get_name(true)
      L5_101516.Text = L6_101517
    end
    L5_101516 = A0_101511._next_update
    if L2_101513 >= L5_101516 then
      L6_101517 = A0_101511
      L5_101516 = A0_101511.update_visible_state
      L5_101516(L6_101517)
    end
  end
end

L4_101487.check_update_state = L5_101488

function L5_101488(A0_101518, A1_101519)
  local L2_101520, L3_101521
  L2_101520 = TRSTR
  L2_101520 = L2_101520["assignment.pass.building_name"]
  L3_101521 = A0_101518._next_update
  if L3_101521 then
    L3_101521 = L2_101485.instance
    local L4_101522, L5_101523 = L3_101521:server_time(), L3_101521
    L5_101523 = A0_101518._next_update
    L5_101523 = L5_101523 - L4_101522
    if L5_101523 < 0 then
      L5_101523 = 0
    end
    local L7_101524 = L3_101486.timediff_tostring(L5_101523)
    L2_101520 = L7_101524
  end
  return L2_101520
end

L4_101487.get_name = L5_101488

function L5_101488(A0_101525)
  local L2_101526 = A0_101525.map.delegate.on_pass_clicked, A0_101525.map.delegate, A0_101525
  L2_101526(A0_101525.map.delegate, A0_101525)
  local L3_101527 = A0_101525.map.delegate
end

L4_101487.on_click = L5_101488
return L4_101487
