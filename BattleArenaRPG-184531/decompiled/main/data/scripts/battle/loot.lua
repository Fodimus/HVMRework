local L0_78155, L3_78158 = require, "utils.common"
L0_78155 = L0_78155(L3_78158)
L3_78158 = require
L3_78158 = L3_78158("ui.item_cell")
local L2_78157 = L0_78155.class()

function L2_78157._init(A0_78159, A1_78160, A2_78161, A3_78162)
  A0_78159.item_id = A2_78161
  A0_78159.terminated = false
  A0_78159.timeout = 5
  A0_78159.root = Sandbox.Container()
  local L4_78163, L5_78164 = A0_78159.root:GetTransformModificator(), A0_78159.root
  A0_78159.pos_transform = L4_78163
  L4_78163 = A0_78159.pos_transform
  L4_78163.Translate = A1_78160
end

function L2_78157.drop(A0_78165, A1_78166, A2_78167)
  local L3_78168
  A0_78165.timeout = nil
  local L3_78168, L10_78175 = A0_78165.dropped, nil
  if L3_78168 then
    return
  end
  
  function L3_78168(A0_78176)
    local L1_78177, L2_78178 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), {38, 33}
    local L3_78179 = {38, 33}, 38
    local L5_78181 = 38
    L5_78181 = A0_78176
    return L1_78177(L2_78178, L3_78179, L5_78181)
  end
  
  L10_78175 = L3_78168
  L10_78175 = L10_78175("ui/items/item_small.layout")
  L1_78156.fill_layout(L10_78175, A0_78165.item_id)
  L10_78175:render()
  local L5_78170 = L10_78175.render
  L5_78170 = L0_78155.new
  L5_78170 = L5_78170({
    Sandbox.ColorizedSprite(),
    Image = L10_78175.image
  })
  L5_78170.Image.Hotspot = {19, 16}
  local L6_78171 = L0_78155.new
  local L7_78172 = {
    Sandbox.ControllerSpriteAlpha(L5_78170),
    Begin = 0,
    End = 1
  }
  L6_78171 = L6_78171(L7_78172)
  L7_78172 = L0_78155.new
  L7_78172 = L7_78172({
    Sandbox.Processor(),
    Time = 0.3,
    Controller = L6_78171
  })
  A0_78165.dropped = true
  local L8_78173, L9_78174 = A1_78166.thread.AddThread, A1_78166.thread, function()
    if A2_78167 and 0.1 < A2_78167 then
      L0_78155.pause(A2_78167)
    end
    L7_78172:Start()
    A1_78166.thread:AddThread(L7_78172)
    A0_78165.root:AddObject(L5_78170)
    A1_78166.ui_layer:AddObject(A0_78165.root)
    L0_78155.pause(0.3)
    if A1_78166.ui and A1_78166.ui.show_drop then
      A1_78166.ui:show_drop(L5_78170)
      local L2_78184 = A1_78166.ui.show_drop
    end
    L2_78184 = A0_78165.root
    L2_78184 = L2_78184.RemoveFromScene
    L2_78184(L2_78184)
    local L1_78183 = L2_78184
  end
  L8_78173(L9_78174, function()
    if A2_78167 and 0.1 < A2_78167 then
      L0_78155.pause(A2_78167)
    end
    L7_78172:Start()
    A1_78166.thread:AddThread(L7_78172)
    A0_78165.root:AddObject(L5_78170)
    A1_78166.ui_layer:AddObject(A0_78165.root)
    L0_78155.pause(0.3)
    if A1_78166.ui and A1_78166.ui.show_drop then
      A1_78166.ui:show_drop(L5_78170)
      local L2_78184 = A1_78166.ui.show_drop
    end
    L2_78184 = A0_78165.root
    L2_78184 = L2_78184.RemoveFromScene
    L2_78184(L2_78184)
    local L1_78183 = L2_78184
  end)
end

return L2_78157
