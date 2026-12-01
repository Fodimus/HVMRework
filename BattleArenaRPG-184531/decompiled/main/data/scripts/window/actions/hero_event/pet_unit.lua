local L0_211450 = require, "utils.common"
local L0_211450, L1_211451 = L0_211450("utils.common"), "utils.common"
L1_211451 = require
local L1_211451, L2_211452 = L1_211451("utils.animation"), "utils.animation"
L2_211452 = require
local L2_211452, L3_211453 = L2_211452("battle.unit"), "battle.unit"
L3_211453 = require
L3_211453 = L3_211453("window.actions.hero_event.unit")
local L4_211454 = L0_211450.class, L3_211453
local L4_211454, L5_211455 = L4_211454(L3_211453), L3_211453
L5_211455 = battle
L5_211455 = L5_211455.HeroContainer
if L5_211455 then
  L5_211455 = battle
  L5_211455 = L5_211455.HeroContainer
  L4_211454.container_class = L5_211455
else
  L5_211455 = Sandbox
  L5_211455 = L5_211455.ContainerShader
  L4_211454.container_class = L5_211455
end

function L5_211455(A0_211456, A1_211457, A2_211458, A3_211459)
  local L5_211460 = L4_211454.baseclass._init, A0_211456, A1_211457
  local L6_211461 = A0_211456, A1_211457, A2_211458
  local L7_211462 = A1_211457, A2_211458, A3_211459
  L5_211460(L6_211461, L7_211462, A2_211458, A3_211459)
  local L8_211463 = A2_211458
end

L4_211454._init = L5_211455

function L5_211455(A0_211464)
  do return A0_211464.scene:get_start_pet_pos() end
  local L2_211465 = A0_211464.scene.get_start_pet_pos
end

L4_211454.get_start_pos = L5_211455

function L5_211455(A0_211466)
  local L1_211467, L2_211468 = A0_211466.scene:get_unit_scale(), A0_211466.scene
  L2_211468 = L1_211451.play_skeleton_animation
  local L2_211468, L3_211469 = L2_211468({
    skelet = "/images/animations/pet_loading.nxa",
    scale = 0.15 * L1_211467,
    play = {"Idle"},
    thread = A0_211466.thread or application.thread,
    dnt_remove = true
  }), {
    skelet = "/images/animations/pet_loading.nxa",
    scale = 0.15 * L1_211467,
    play = {"Idle"},
    thread = A0_211466.thread or application.thread,
    dnt_remove = true
  }
  A0_211466.busy_indicator = L2_211468
  A0_211466.busy_indicator_action = "Idle"
  L3_211469 = L2_211452.attach_load_bar
  local L4_211470 = L2_211468, A0_211466.thread
  L3_211469(L4_211470, A0_211466.thread)
  local L5_211471 = A0_211466.thread
  L3_211469 = L2_211468.container
  return L3_211469
end

L4_211454.create_busy = L5_211455

function L5_211455(A0_211472)
  local L1_211473, L2_211474, L3_211475
  L1_211473 = A0_211472.position
  L1_211473 = L1_211473.y
  L2_211474 = 0
  if L1_211473 < -40 then
    L2_211474 = 4
  elseif L1_211473 < 80 then
    L2_211474 = 11
  else
    L2_211474 = 18
  end
  L3_211475 = A0_211472.root
  L3_211475.Order = L2_211474
end

L4_211454.update_order = L5_211455
return L4_211454
