local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A1_2.task_id
  L3_2 = A1_2.size
  L4_2 = A1_2.scale
  L5_2 = {}
  L6_2 = L3_2[1]
  L6_2 = L6_2 * L4_2
  L7_2 = L3_2[2]
  L7_2 = L7_2 * L4_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = Sandbox
  L6_2 = L6_2.mygui
  L6_2 = L6_2.RenderManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.renderLayout
  L8_2 = L3_2
  L9_2 = A1_2.layout
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L1_1.campaign_tasks
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L2_2]
  L8_2 = L7_2.stage_def
  L9_2 = nil
  L10_2 = L1_1.battles
  L10_2 = L10_2.by_id
  L11_2 = L8_2.id
  L10_2 = L10_2[L11_2]
  L11_2 = ipairs
  L12_2 = L10_2.waves
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = ipairs
    L17_2 = L15_2.monsters
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L20_2.is_gui_boss
      if L21_2 then
        L9_2 = L20_2.id
        break
      end
    end
  end
  if not L9_2 then
    return
  end
  L11_2 = L1_1
  L12_2 = L11_2
  L11_2 = L11_2.get_unit_icon
  L13_2 = L9_2
  L14_2 = nil
  L15_2 = nil
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = L2_1.get_avatar_image
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  if not L12_2 then
    return
  end
  L14_2 = L6_2
  L13_2 = L6_2.findWidget
  L15_2 = "icon"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.image = L12_2
  L14_2 = L6_2
  L13_2 = L6_2.render
  L13_2(L14_2)
  L13_2 = L6_2.image
  L14_2 = L13_2
  L13_2 = L13_2.SetSize
  L15_2 = L5_2[1]
  L16_2 = L5_2[2]
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L6_2.image
  L14_2 = {}
  L15_2 = L5_2[1]
  L15_2 = L15_2 * 0.5
  L16_2 = L5_2[2]
  L16_2 = L16_2 * 0.5
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.Hotspot = L14_2
  A0_2._icon = L6_2
  A0_2._real_size = L5_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2._icon = nil
end

L3_1.discard = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = Sandbox
  L1_2 = L1_2.ColorizedSprite
  L1_2 = L1_2()
  L2_2 = A0_2._icon
  L2_2 = L2_2.image
  L1_2.Image = L2_2
  return L1_2
end

L3_1.create_sprite = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._real_size
  return L1_2
end

L3_1.get_size = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._icon
  if not L1_2 then
    return
  end
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.render
  L1_2(L2_2)
  L1_2 = A0_2._real_size
  if L1_2 then
    L1_2 = A0_2._icon
    L1_2 = L1_2.image
    L2_2 = L1_2
    L1_2 = L1_2.SetSize
    L3_2 = A0_2._real_size
    L3_2 = L3_2[1]
    L4_2 = A0_2._real_size
    L4_2 = L4_2[2]
    L1_2(L2_2, L3_2, L4_2)
  end
end

L3_1.render = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._icon
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2._icon
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "icon"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.isTypeOf
  L4_2 = "DelayedMaskImageWidget"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.IsBusy
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L3_1.is_ready = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.AddThread
  
  function L4_2()
    local L0_3, L1_3
    while true do
      L0_3 = L0_1.pause
      L1_3 = 0.1
      L0_3(L1_3)
      L0_3 = A0_2._icon
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.is_ready
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          goto lbl_13
        end
      end
      do return end
      ::lbl_13::
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.render
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L3_1.start = L4_1
return L3_1
