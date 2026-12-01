local L0_101149 = require, "utils.common"
local L0_101149, L1_101150 = L0_101149("utils.common"), "utils.common"
L1_101150 = require
local L1_101150, L2_101151 = L1_101150("isometric_battle.tutorial.pointer"), "isometric_battle.tutorial.pointer"
L2_101151 = require
L2_101151 = L2_101151("window.actions.depths_chaos.scene_shadow")
local L3_101152 = L0_101149.class, L2_101151
local L3_101152, L4_101153 = L3_101152(L2_101151), L2_101151

function L4_101153(A0_101154)
  A0_101154:init_fader_class()
  local L1_101155 = A0_101154:get_hole_position()
  A0_101154.fader:show(L1_101155)
  if A0_101154.scene.battle then
    A0_101154._pointer = L1_101150(A0_101154.scene, 0.3)
    local L2_101156 = Sandbox.ContainerBlend()
    A0_101154.fader.ui:findWidget("pointer").object = L2_101156
    local L3_101157, L4_101158 = L2_101156.AddObject, L2_101156, A0_101154._pointer
    L3_101157(L4_101158, A0_101154._pointer.root)
    local L5_101159 = A0_101154._pointer.root
    A0_101154.overlap_scene = L2_101156
  end
end

L3_101152.show = L4_101153
return L3_101152
