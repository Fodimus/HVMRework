local L0_76859, L4_76863 = require, "utils.common"
L0_76859 = L0_76859(L4_76863)
L4_76863 = require
local L4_76863, L2_76861 = L4_76863("ui.alpha_fade"), "ui.alpha_fade"
L2_76861 = require
L2_76861 = L2_76861("utils.animation")
local L3_76862 = L0_76859.class()

function L3_76862._init(A0_76864, A1_76865, A2_76866)
  local L3_76867 = L0_76859.new, {
    Sandbox.ContainerBlend()
  }
  L3_76867 = L3_76867({
    Sandbox.ContainerBlend()
  })
  local L4_76868 = A1_76865.findWidget, A1_76865, "pointer"
  L4_76868 = L4_76868(A1_76865, "pointer")
  L4_76868.object = L3_76867
  A0_76864.pointer_fader = L1_76860(L4_76868, 1)
  A0_76864.pointer_fader.speed = 3
  local L5_76869 = L2_76861.load_skeleton_animation
  L5_76869 = L5_76869({
    skelet = "/images/animations/pointer.nxa",
    scale = 0.5
  })
  L3_76867:AddObject(L5_76869.container)
  local L9_76873 = L5_76869.transform
  L9_76873.Origin = {320, 320}
  A0_76864.pointer = L5_76869
  A0_76864.thread = A2_76866
  L9_76873 = A0_76864.thread
  L9_76873 = L9_76873.AddThread
  local L7_76871 = L9_76873, L5_76869.controller
  L9_76873(L7_76871, L5_76869.controller)
  local L8_76872 = L5_76869.controller
end

function L3_76862.show(A0_76874, A1_76875)
  local L2_76876
  L2_76876 = {
    A1_76875.left + A1_76875.width * 0.5,
    A1_76875.top + A1_76875.height * 0.5
  }
  A0_76874.pointer_pos = L2_76876
  L2_76876 = A0_76874.pointer
  L2_76876 = L2_76876.transform
  L2_76876.Translate = A0_76874.pointer_pos
  L2_76876 = nil
  if A0_76874.pointer_pos[2] > 160 then
    L2_76876 = "Top"
  else
    L2_76876 = "Back"
  end
  if A0_76874.pointer_pos[1] > 240 then
    L2_76876 = L2_76876 .. "_Left"
  else
    L2_76876 = L2_76876 .. "_Right"
  end
  A0_76874.pointer.data:SetMix(L2_76876, "Loop", 0)
  A0_76874.pointer.data:SetMix("Loop", L2_76876, 0)
  local L7_76881 = A0_76874.pointer.data.SetMix
  L7_76881 = A0_76874.pointer
  L7_76881 = L7_76881.controller
  L7_76881 = L7_76881.StartAnimation
  L7_76881(L7_76881, L2_76876, 1)
  L7_76881 = A0_76874.pointer
  L7_76881 = L7_76881.controller
  L7_76881 = L7_76881.AddAnimation
  L7_76881(L7_76881, "Loop", 0)
  local L6_76880 = L7_76881
  L7_76881 = A0_76874.pointer_fader
  L6_76880 = L7_76881
  L7_76881 = L7_76881.show
  L7_76881(L6_76880)
end

function L3_76862.hide(A0_76882)
  A0_76882.pointer_fader:hide()
  local L2_76883 = A0_76882.pointer_fader.hide
end

return L3_76862
