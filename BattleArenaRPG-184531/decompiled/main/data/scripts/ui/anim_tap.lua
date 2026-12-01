local L0_188264, L4_188268 = require, "ui.scene_manager"
L0_188264 = L0_188264(L4_188268)
L4_188268 = require
local L4_188268, L2_188266 = L4_188268("utils.animation"), "utils.animation"
L2_188266 = require
L2_188266 = L2_188266("utils.common")
local L3_188267 = L2_188266.class()

function L3_188267.init(A0_188269, A1_188270)
  A0_188269.scene = A1_188270
  A0_188269.skeleton = L1_188265.load_skeleton_animation({
    skelet = "/images/animations/tap_anim.nxa",
    scale = 0.18
  })
  A0_188269.root = A1_188270:create_tap_layer()
  A0_188269.root:AddObject(A0_188269.skeleton.container)
  local L2_188271, L3_188272 = A1_188270.root_thread.AddThread, A1_188270.root_thread, A0_188269.skeleton
  L2_188271(L3_188272, A0_188269.skeleton.controller)
  local L4_188273 = A0_188269.skeleton.controller
end

function L3_188267.show_touch_animation(A0_188274, A1_188275)
  if A0_188274.skeleton then
    local L2_188276 = A0_188274.skeleton.container:GetTransformModificator()
    L2_188276.Translate = A1_188275
    local L3_188277 = math.random, 1
    L3_188277 = L3_188277(1, 4)
    local L4_188278 = "Tap_", L3_188277
    L4_188278 = L4_188278 .. L3_188277
    local L5_188279, L6_188280 = A0_188274.skeleton.controller.StartAnimation, A0_188274.skeleton.controller, L4_188278
    local L7_188281 = L4_188278, 1
    L5_188279(L6_188280, L7_188281, 1)
    local L8_188282 = 1
  end
end

function L3_188267.discard(A0_188283)
  if A0_188283.skeleton and A0_188283.scene then
    A0_188283.is_show_anim = nil
    A0_188283.skeleton:destroy()
    A0_188283.scene:destroy_tap_layer()
    local L2_188284 = A0_188283.scene.destroy_tap_layer
  end
end

return L3_188267
