local L0_33340, L1_33341, L2_33342, L3_33343, L4_33344

function L0_33340(A0_33349, A1_33350)
  A0_33349(A1_33350)
  A1_33350.unit.skip_do_action = false
  if A1_33350.unit.delegate then
    local L2_33351, L3_33352 = A1_33350.unit.delegate.skeleton.controller.AddAnimation, A1_33350.unit.delegate.skeleton.controller, "Idle"
    local L4_33353 = "Idle", 0
    L2_33351(L3_33352, L4_33353, 0)
    local L5_33354 = 0
  end
end

function L1_33341(A0_33355, A1_33356, A2_33357)
  A1_33356.unit.skip_do_action = true
  local L3_33358 = A0_33355, A1_33356
  local L4_33359 = A1_33356, A2_33357
  L3_33358 = L3_33358(L4_33359, A2_33357)
  L4_33359 = override_method
  local L5_33360 = L3_33358.on_removed, L0_33340
  local L4_33359, L6_33361 = L4_33359(L5_33360, L0_33340), L0_33340
  L3_33358.on_removed = L4_33359
  return L3_33358
end

function L2_33342(A0_33362, A1_33363, A2_33364)
  local L3_33365 = Engine.calc_distance_linear, A2_33364.position
  L3_33365 = L3_33365(A2_33364.position, A1_33363.unit.position)
  if L3_33365 > A1_33363.max_range then
    return false, "too far"
  end
  local L4_33366 = A0_33362, A1_33363
  local L5_33367 = A1_33363, A2_33364
  do return L4_33366(L5_33367, A2_33364) end
  local L6_33368 = A2_33364
end

function L3_33343(A0_33369, A1_33370, A2_33371, A3_33372, A4_33373)
  if not A1_33370.skip_do_action then
    local L6_33374 = A0_33369, A1_33370, A2_33371
    local L7_33375 = A1_33370, A2_33371, A3_33372
    local L8_33376 = A2_33371, A3_33372, A4_33373
    L6_33374(L7_33375, L8_33376, A3_33372, A4_33373)
    local L9_33377 = A3_33372
  end
end

L4_33344 = hero
L4_33344 = L4_33344.skills
L4_33344 = L4_33344.MonsTurtle_atk2
if L4_33344 then
  local L8_33348 = hero, override_method(hero.set_action, L3_33343)
  L8_33348.set_action = override_method(hero.set_action, L3_33343)
  L8_33348 = override_method
  L8_33348 = L8_33348(L4_33344.can_cast_with_target, L2_33342)
  L4_33344.can_cast_with_target = L8_33348
  L8_33348 = override_method
  local L6_33346 = L4_33344.create_buff, L1_33341
  local L8_33348, L7_33347 = L8_33348(L6_33346, L1_33341), L1_33341
  L4_33344.create_buff = L8_33348
end
