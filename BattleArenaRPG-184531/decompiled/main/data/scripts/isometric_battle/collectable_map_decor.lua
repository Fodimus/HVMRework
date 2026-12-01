local L0_99201 = require, "utils.common"
local L0_99201, L1_99202 = L0_99201("utils.common"), "utils.common"
L1_99202 = require
local L1_99202, L2_99203 = L1_99202("model.isometric_battle.engine"), "model.isometric_battle.engine"
L2_99203 = require
local L2_99203, L3_99204 = L2_99203("isometric_battle.map_decor"), "isometric_battle.map_decor"
L3_99204 = require
local L3_99204, L4_99205 = L3_99204("battle.unit"), "battle.unit"
L4_99205 = Sandbox
L4_99205 = L4_99205.Vector2f
local L5_99206 = L0_99201.class, L2_99203
local L5_99206, L6_99207 = L5_99206(L2_99203), L2_99203
L6_99207 = Sandbox
L6_99207 = L6_99207.ContainerShader
L5_99206.container_class = L6_99207
L6_99207 = L3_99204.add_popup
L5_99206.add_popup = L6_99207

function L6_99207(A0_99208, A1_99209)
  L5_99206.baseclass._init(A0_99208, A1_99209)
  local L3_99210 = A0_99208.set_pos, A0_99208, A0_99208.model
  L3_99210(A0_99208, A0_99208.model.position)
  local L4_99211 = A0_99208
end

L5_99206._init = L6_99207

function L6_99207(A0_99212, A1_99213)
  A0_99212:load_animation()
  local L2_99214 = A0_99212.load_animation
  if A1_99213 then
    L2_99214 = A1_99213.scale
    if L2_99214 then
      goto lbl_9
    end
  end
  L2_99214 = 1
  ::lbl_9::
  A0_99212.object_transform.Scale = L2_99214
  if A0_99212.def.mirror then
    A0_99212.object_transform.ScaleX = -A0_99212.object_transform.ScaleX
  end
  A0_99212.root.Order = A0_99212.model.position[2]
  A0_99212.object_container.Shader = shaders.fade:Clone()
  A0_99212.highligt = A0_99212.object_container.Shader:GetFloatUniform("highligt")
  A0_99212.highligt.Value = 0
  A0_99212.highligt_ctr = Sandbox.ControllerUniformFloat(A0_99212.highligt)
  A0_99212.highligt_pr = L0_99201.new({
    Sandbox.Processor(),
    Controller = A0_99212.highligt_ctr
  })
  local L6_99218 = A0_99212.object_container.Shader:GetColorUniform("fadeColor"), Sandbox.Color, 0, 0, 0
  local L7_99219 = Sandbox.Color, 0, 0, 0, 0
  local L7_99219, L8_99220 = L7_99219(0, 0, 0, 0), 0
  L6_99218.Value = L7_99219
  L6_99218 = A0_99212.object_container
  L6_99218 = L6_99218.Shader
  L7_99219 = L6_99218
  L6_99218 = L6_99218.GetFloatUniform
  L8_99220 = "fade"
  L6_99218 = L6_99218(L7_99219, L8_99220)
  A0_99212.fade_u_obj = L6_99218
  L6_99218 = A0_99212.fade_u_obj
  L6_99218.Value = 0
end

L5_99206.load_visual = L6_99207

function L6_99207(A0_99221, A1_99222)
  local L5_99226 = A0_99221.highligt_ctr, A0_99221.highligt
  L5_99226.Begin = A0_99221.highligt.Value
  L5_99226 = A0_99221.highligt_ctr
  L5_99226.End = 0.7
  L5_99226 = A0_99221.highligt_pr
  L5_99226.Time = 0.05
  L5_99226 = A0_99221.highligt_pr
  
  function L5_99226.OnEnd()
    local L0_99227, L3_99230 = L0_99201.call_delayed, A0_99221.battle
    L3_99230 = L3_99230.thread
    local L2_99229 = 0.05, function()
      A0_99221.highligt_ctr.Begin = A0_99221.highligt.Value
      A0_99221.highligt_ctr.End = 0
      A0_99221.highligt_pr.Time = 0.1
      A0_99221.highligt_pr.OnEnd = nil
      A0_99221.highligt_pr:Stop()
      A0_99221.highligt_pr:Start()
      local L0_99231 = A0_99221.battle.thread.AddThread, A0_99221.battle.thread, A0_99221.highligt_pr
      L0_99231(A0_99221.battle.thread, A0_99221.highligt_pr)
    end
    L0_99227(L3_99230, L2_99229, function()
      A0_99221.highligt_ctr.Begin = A0_99221.highligt.Value
      A0_99221.highligt_ctr.End = 0
      A0_99221.highligt_pr.Time = 0.1
      A0_99221.highligt_pr.OnEnd = nil
      A0_99221.highligt_pr:Stop()
      A0_99221.highligt_pr:Start()
      local L0_99231 = A0_99221.battle.thread.AddThread, A0_99221.battle.thread, A0_99221.highligt_pr
      L0_99231(A0_99221.battle.thread, A0_99221.highligt_pr)
    end)
  end
  
  L5_99226 = L0_99201.call_delayed
  local L3_99224 = A0_99221.battle.thread, A1_99222 - 0.1
  local L4_99225 = A1_99222 - 0.1, function()
    A0_99221.highligt_pr:Stop()
    A0_99221.highligt_pr:Start()
    local L0_99232, L1_99233 = A0_99221.battle.thread.AddThread, A0_99221.battle.thread, A0_99221.highligt_pr
    L0_99232(L1_99233, A0_99221.highligt_pr)
  end
  L5_99226(L3_99224, L4_99225, function()
    A0_99221.highligt_pr:Stop()
    A0_99221.highligt_pr:Start()
    local L0_99232, L1_99233 = A0_99221.battle.thread.AddThread, A0_99221.battle.thread, A0_99221.highligt_pr
    L0_99232(L1_99233, A0_99221.highligt_pr)
  end)
end

L5_99206.do_highligt = L6_99207

function L6_99207(A0_99234, A1_99235)
  local L2_99236 = L3_99204.baseclass.destroy, A0_99234
  local L3_99237 = A0_99234, A1_99235
  L2_99236(L3_99237, A1_99235)
  local L4_99238 = A1_99235
  L2_99236 = A0_99234.alpha_pr
  if L2_99236 then
    L2_99236 = A0_99234.alpha_pr
    L2_99236.OnEnd = nil
  end
  L2_99236 = A0_99234.highligt_pr
  if L2_99236 then
    L2_99236 = A0_99234.highligt_pr
    L2_99236.OnEnd = nil
  end
end

L5_99206.destroy = L6_99207

function L6_99207(A0_99239)
  A0_99239:destroy(nil)
  local L3_99241 = A0_99239.destroy
  L3_99241 = A0_99239.model
  if L3_99241 then
    L3_99241 = A0_99239.model
    L3_99241.delegate = nil
    A0_99239.model = nil
  end
  L3_99241 = A0_99239.object_container
  L3_99241 = L3_99241.Clear
  L3_99241(L3_99241)
end

L5_99206.discard = L6_99207
return L5_99206
