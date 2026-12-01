local L0_102210, L6_102216, L7_102217 = require, "utils.common", nil
L0_102210 = L0_102210(L6_102216)
L6_102216 = require
L7_102217 = "model.defs"
L6_102216 = L6_102216(L7_102217)
L7_102217 = require
local L7_102217, L3_102213 = L7_102217("client.context"), "client.context"
L3_102213 = require
local L3_102213, L4_102214 = L3_102213("utils.animation"), "utils.animation"
L4_102214 = require
L4_102214 = L4_102214("ui.utils")
local L5_102215 = L0_102210.class()

function L5_102215._init(A0_102218, A1_102219, A2_102220, A3_102221, A4_102222)
  A0_102218._parent = A4_102222
  A0_102218._thread = Sandbox.ThreadsMgr()
  A0_102218.id = A1_102219
  A0_102218._stage_def = A2_102220
  A0_102218.pos = A3_102221
  A0_102218.container = Sandbox.Container()
  local L5_102223 = A0_102218.container:GetTransformModificator()
  local L8_102226 = Sandbox.Vector2f(A0_102218.pos.x, A0_102218.pos.y)
  L5_102223.Translate = L8_102226
  L8_102226 = A0_102218.create_stage_params
  L8_102226(A0_102218)
  L8_102226 = A0_102218.create_visual
  L8_102226(A0_102218)
  local L7_102225 = A0_102218
end

function L5_102215.create_stage_params(A0_102227)
  local L1_102228, L2_102229, L3_102230
  L1_102228 = L2_102212.instance
  L2_102229 = A0_102227._stage_def
  L2_102229 = L2_102229.id
  L3_102230 = L1_102228.model
  L3_102230 = L3_102230.stages
  L3_102230 = L3_102230[L2_102229]
  local L4_102231 = L3_102230:is_completed()
  A0_102227.is_complete = L4_102231
  L4_102231 = A0_102227.is_complete
  if not L4_102231 then
    L4_102231 = L1_102211.stages
    L4_102231 = L4_102231.by_id
    L4_102231 = L4_102231[A0_102227._stage_def.required_stage]
    if L4_102231 then
      local L7_102234 = L1_102228.model.stages[L4_102231.id], L1_102228.model.stages[L4_102231.id]:is_completed()
      A0_102227.is_active = L1_102228.model.stages[L4_102231.id]:is_completed()
    end
  end
  L4_102231 = L1_102211.campaign_tasks
  L4_102231 = L4_102231.by_stage_id
  L4_102231 = L4_102231[L2_102229]
  if L4_102231 then
    L7_102234 = L4_102231[1]
    if L7_102234 then
      goto lbl_36
    end
  end
  L7_102234 = nil
  ::lbl_36::
  A0_102227.task = L7_102234
  L7_102234 = L1_102228.available
  L7_102234 = L7_102234.get_campaign_task
  local L7_102234, L6_102233 = L7_102234(L7_102234), L7_102234
  L6_102233 = A0_102227.task
  if L6_102233 and L7_102234 then
    L6_102233 = A0_102227.task
    L6_102233 = L6_102233.id
    L6_102233 = L6_102233 == L7_102234
    A0_102227.is_big = L6_102233
  end
end

function L5_102215.create_skeleton(A0_102235)
  local L1_102236 = L3_102213.load_skeleton_animation, {
    skelet = "/images/animations/map_episode.nxa",
    scale = 1
  }
  local L1_102236, L2_102237 = L1_102236({
    skelet = "/images/animations/map_episode.nxa",
    scale = 1
  }), {
    skelet = "/images/animations/map_episode.nxa",
    scale = 1
  }
  L2_102237 = "0"
  if A0_102235.is_complete then
    L2_102237 = "2"
  elseif A0_102235.is_active then
    L2_102237 = "1"
  end
  if (A0_102235.id == 1 or A0_102235.is_big) and not A0_102235.is_active then
    L2_102237 = L2_102237 .. "_b"
  end
  A0_102235._anim = L2_102237
  local L3_102238, L4_102239 = L1_102236.controller.StartAnimation, L1_102236.controller, L2_102237
  local L5_102240 = L2_102237 .. "_idle", 0
  L3_102238(L4_102239, L5_102240, 0)
  local L6_102241 = 0
  return L1_102236
end

function L5_102215.create_visual(A0_102242)
  local L1_102243 = A0_102242:create_skeleton()
  if A0_102242.is_big then
    A0_102242.boss_icon = A0_102242:create_boss_icon()
    if A0_102242.boss_icon then
      A0_102242.container:AddObject(A0_102242.boss_icon.container)
      A0_102242._thread:AddThread(A0_102242.boss_icon.controller)
      A0_102242.boss_icon.renderer:start(A0_102242._thread)
      A0_102242.container.Order = 100
    end
  end
  A0_102242.skeleton = L1_102243
  A0_102242.container:AddObject(L1_102243.container)
  local L2_102244, L3_102245 = A0_102242._thread.AddThread, A0_102242._thread, L1_102243.controller
  L2_102244(L3_102245, L1_102243.controller)
  local L4_102246 = L1_102243.controller
end

function L5_102215.hide(A0_102247)
  A0_102247.container:GetColorModificator().Alpha = 0
  if A0_102247.boss_icon then
    local L1_102248, L2_102249 = A0_102247.boss_icon.container:GetColorModificator(), A0_102247.boss_icon.container
    L1_102248.Alpha = 0
  end
end

function L5_102215.show_appear(A0_102250)
  A0_102250.container:GetColorModificator().Alpha = 1
  if A0_102250.id == 1 then
    A0_102250.skeleton.controller:StartAnimation("2_b_appear", 1)
    A0_102250.skeleton.controller:AddAnimation("2_b_idle", 0)
  elseif A0_102250.is_active then
    A0_102250.skeleton.controller:StartAnimation("0_b_appear", 1)
    A0_102250.skeleton.controller:AddAnimation("0_b_idle", 0)
  else
    A0_102250.skeleton.controller:StartAnimation(A0_102250._anim .. "_appear", 1)
    local L1_102251, L2_102252 = A0_102250.skeleton.controller.AddAnimation, A0_102250.skeleton.controller, A0_102250._anim
    local L3_102253 = A0_102250._anim .. "_idle", 0
    L1_102251(L2_102252, L3_102253, 0)
    local L4_102254 = 0
  end
end

function L5_102215.show_active_appear(A0_102255)
  A0_102255.skeleton.controller:StartAnimation("1_anim", 1)
  local L2_102256 = A0_102255.skeleton.controller.AddAnimation, A0_102255.skeleton.controller, "1_idle"
  local L3_102257 = A0_102255.skeleton.controller, "1_idle", 0
  L2_102256(L3_102257, "1_idle", 0)
  local L4_102258 = "1_idle"
end

function L5_102215.create_boss_icon(A0_102259)
  local L2_102261 = Sandbox.ContainerBlend
  L2_102261 = L2_102261()
  local L3_102262 = L4_102214.create_task_boss_obj({
    task_id = A0_102259.task.id,
    size = {40, 44},
    scale = 2,
    layout = "ui/campaign/episode_boss_icon.layout"
  }), L4_102214.create_task_boss_obj({
    task_id = A0_102259.task.id,
    size = {40, 44},
    scale = 2,
    layout = "ui/campaign/episode_boss_icon.layout"
  }):create_sprite()
  local L4_102263 = L4_102214.create_task_boss_obj({
    task_id = A0_102259.task.id,
    size = {40, 44},
    scale = 2,
    layout = "ui/campaign/episode_boss_icon.layout"
  }):create_sprite(), {40, 44}, 40
  L4_102263.Pos = {40, 44}
  local L5_102264, L6_102265 = L3_102213.load_skeleton_animation({
    skelet = "/images/animations/map_boss_anim.nxa",
    scale = 0.84
  }), L3_102213.load_skeleton_animation({
    skelet = "/images/animations/map_boss_anim.nxa",
    scale = 0.84
  }).controller.StartAnimation, L3_102213.load_skeleton_animation({
    skelet = "/images/animations/map_boss_anim.nxa",
    scale = 0.84
  }).controller, "idle"
  local L7_102266 = L3_102213.load_skeleton_animation({
    skelet = "/images/animations/map_boss_anim.nxa",
    scale = 0.84
  }).controller, "idle", 0
  L6_102265(L7_102266, "idle", 0)
  local L8_102267 = "idle"
  L6_102265 = L5_102264.transform
  L7_102266 = {L8_102267, -54}
  L8_102267 = 0
  L6_102265.Translate = L7_102266
  L5_102264.renderer = L3_102262
  return L5_102264
end

function L5_102215.show_boss_appear(A0_102268)
  A0_102268.boss_icon.container:GetColorModificator().Alpha = 1
  A0_102268.boss_icon.controller:StartAnimation("appearence", 1)
  local L1_102269, L2_102270 = A0_102268.boss_icon.controller.AddAnimation, A0_102268.boss_icon.controller, "idle"
  local L3_102271 = "idle", 0
  L1_102269(L2_102270, L3_102271, 0)
  local L4_102272 = 0
end

function L5_102215.show_anim_change(A0_102273, A1_102274, A2_102275)
  A0_102273.skeleton.controller:StartAnimation(A1_102274._anim .. "_idle", 0)
  if A1_102274.boss_icon and not A0_102273.boss_icon then
    A0_102273.container:AddObject(A1_102274.boss_icon.container)
    A0_102273._thread:AddThread(A1_102274.boss_icon.controller)
    A0_102273.container.Order = 100
    local L5_102278 = A1_102274.boss_icon.controller.StartAnimation, A1_102274.boss_icon.controller, "idle", 1
    L5_102278(A1_102274.boss_icon.controller, "idle", 1)
    local L6_102279 = A1_102274.boss_icon.controller
    repeat
      do break end -- pseudo-goto
      L5_102278 = A0_102273.boss_icon
      if L5_102278 then
        L5_102278 = A1_102274.boss_icon
        if not L5_102278 then
          L5_102278 = A0_102273.boss_icon
          L5_102278 = L5_102278.container
          L6_102279 = L5_102278
          L5_102278 = L5_102278.GetColorModificator
          L5_102278 = L5_102278(L6_102279)
          L5_102278.Alpha = 0
          L6_102279 = A0_102273
          L5_102278 = A0_102273.scroll_to_boss
          L5_102278(L6_102279)
        end
      end
    until true
  end
  L5_102278 = A0_102273._thread
  L6_102279 = L5_102278
  L5_102278 = L5_102278.AddThread
  L5_102278(L6_102279, function()
    if A2_102275 then
      L0_102210.pause(A2_102275)
    end
    if A1_102274.boss_icon then
      A1_102274.boss_icon.controller:StartAnimation("kill", 1)
      L0_102210.pause(L6_102216)
      A0_102273._thread:RemoveThread(A1_102274.boss_icon.controller)
      A0_102273.container:RemoveObject(A1_102274.boss_icon.container)
    elseif A0_102273.boss_icon then
      A0_102273.skeleton.controller:StartAnimation(A0_102273._anim .. "_idle", 0)
      A0_102273.boss_icon.container:GetColorModificator().Alpha = 1
      A0_102273.boss_icon.controller:StartAnimation("appearence", 1)
      A0_102273.boss_icon.controller:AddAnimation("idle", 0)
    end
    if A0_102273.is_complete then
      A0_102273.skeleton.controller:StartAnimation("1_to_2", 1)
      A0_102273.skeleton.controller:AddAnimation(A0_102273._anim .. "_idle", 0)
    elseif A0_102273.is_active then
      if A1_102274.is_big then
        A0_102273.skeleton.controller:StartAnimation("1_anim", 1)
        A0_102273.skeleton.controller:AddAnimation(A0_102273._anim .. "_idle", 0)
      else
        A0_102273.skeleton.controller:StartAnimation("1_appear", 1)
        local L0_102280, L1_102281 = A0_102273.skeleton.controller.AddAnimation, A0_102273.skeleton.controller, A0_102273._anim
        local L2_102282 = A0_102273._anim .. "_idle", 0
        L0_102280(L1_102281, L2_102282, 0)
        local L3_102283 = 0
      end
    end
  end)
  L5_102278 = A1_102274.boss_icon
  if L5_102278 or A2_102275 then
    L5_102278 = L6_102216
    return L5_102278
  end
end

function L5_102215.scroll_to_boss(A0_102284)
  local L1_102285
  L1_102285 = A0_102284._parent
  local L1_102285, L6_102290, L7_102291 = L1_102285.map, nil, nil
  L1_102285 = L1_102285.scale
  L6_102290 = A0_102284._parent
  L6_102290 = L6_102290.map
  L7_102291 = L6_102290
  L6_102290 = L6_102290.get_pos
  L6_102290 = L6_102290(L7_102291)
  L7_102291 = A0_102284._parent
  L7_102291 = L7_102291._def
  L7_102291 = L7_102291.position
  L7_102291 = L7_102291.x
  L7_102291 = L7_102291 + A0_102284.pos.x
  local L4_102288, L5_102289 = A0_102284._parent:get_center(), A0_102284._parent
  L5_102289 = L4_102288.x
  L5_102289 = L7_102291 - L5_102289
  L5_102289 = L5_102289 * L1_102285
  if L5_102289 > L6_102290.x then
    L5_102289 = L4_102288.x
    L5_102289 = L7_102291 - L5_102289
    L5_102289 = L5_102289 * L1_102285
    L5_102289 = L5_102289 - L6_102290.x
    local L8_102292 = A0_102284._parent.map.set_pos, A0_102284._parent.map, Sandbox.Vector2f, L6_102290.x
    local L9_102293 = A0_102284._parent.map, Sandbox.Vector2f, L6_102290.x + L5_102289, L6_102290.y
    local L10_102294 = Sandbox.Vector2f(L6_102290.x + L5_102289, L6_102290.y)
    L8_102292(L9_102293, L10_102294, Sandbox.Vector2f(L6_102290.x + L5_102289, L6_102290.y))
  end
end

function L5_102215.destroy(A0_102295)
  A0_102295._thread:Clear()
  A0_102295.container:Clear()
  local L2_102296 = A0_102295.container.Clear
end

return L5_102215
