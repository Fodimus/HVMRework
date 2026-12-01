local L0_79818, L3_79821 = require, "utils.common"
L0_79818 = L0_79818(L3_79821)
L3_79821 = require
L3_79821 = L3_79821("ui.item_cell")
local L2_79820 = L0_79818.class()

function L2_79820._init(A0_79822, A1_79823, A2_79824)
  A0_79822.item_id = A2_79824
  A0_79822.terminated = false
  A0_79822.timeout = 5
  A0_79822.root = Sandbox.Container()
  local L3_79825, L4_79826 = A0_79822.root:GetTransformModificator(), A0_79822.root
  A0_79822.pos_transform = L3_79825
  L3_79825 = A0_79822.pos_transform
  L3_79825.Translate = A1_79823
end

function L2_79820.drop(A0_79827, A1_79828, A2_79829, A3_79830)
  local L4_79831
  A0_79827.timeout = nil
  local L4_79831, L11_79838 = A0_79827.dropped, nil
  if L4_79831 then
    return
  end
  
  function L4_79831(A0_79839)
    local L1_79840, L2_79841 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), {38, 33}
    local L3_79842 = {38, 33}, 38
    local L5_79844 = 38
    L5_79844 = A0_79839
    return L1_79840(L2_79841, L3_79842, L5_79844)
  end
  
  L11_79838 = L4_79831
  L11_79838 = L11_79838("ui/items/item_small.layout")
  L1_79819.fill_layout(L11_79838, A0_79827.item_id)
  L11_79838:render()
  local L6_79833 = L11_79838.render
  L6_79833 = L0_79818.new
  L6_79833 = L6_79833({
    Sandbox.ColorizedSprite(),
    Image = L11_79838.image
  })
  L6_79833.Image.Hotspot = {19, 16}
  local L7_79834 = L0_79818.new
  local L8_79835 = {
    Sandbox.ControllerSpriteAlpha(L6_79833),
    Begin = 0,
    End = 1
  }
  L7_79834 = L7_79834(L8_79835)
  L8_79835 = L0_79818.new
  L8_79835 = L8_79835({
    Sandbox.Processor(),
    Time = 0.3,
    Controller = L7_79834
  })
  A0_79827.dropped = true
  local L9_79836, L10_79837 = A1_79828.root_thread.AddThread, A1_79828.root_thread, function()
    if A2_79829 and 0.1 < A2_79829 then
      L0_79818.pause(A2_79829)
    end
    L8_79835:Start()
    A1_79828.root_thread:AddThread(L8_79835)
    A0_79827.root:AddObject(L6_79833)
    local L0_79845 = A1_79828:get_effects_scene()
    L0_79845:AddObject(A0_79827.root)
    L0_79818.pause(0.3)
    if A1_79828.animate_drop_item then
      A1_79828:animate_drop_item(L6_79833, A3_79830)
      local L4_79848 = A1_79828.animate_drop_item
    end
    L4_79848 = A0_79827.root
    L4_79848 = L4_79848.RemoveFromScene
    L4_79848(L4_79848)
    local L2_79847 = L4_79848
  end
  L9_79836(L10_79837, function()
    if A2_79829 and 0.1 < A2_79829 then
      L0_79818.pause(A2_79829)
    end
    L8_79835:Start()
    A1_79828.root_thread:AddThread(L8_79835)
    A0_79827.root:AddObject(L6_79833)
    local L0_79845 = A1_79828:get_effects_scene()
    L0_79845:AddObject(A0_79827.root)
    L0_79818.pause(0.3)
    if A1_79828.animate_drop_item then
      A1_79828:animate_drop_item(L6_79833, A3_79830)
      local L4_79848 = A1_79828.animate_drop_item
    end
    L4_79848 = A0_79827.root
    L4_79848 = L4_79848.RemoveFromScene
    L4_79848(L4_79848)
    local L2_79847 = L4_79848
  end)
end

return L2_79820
