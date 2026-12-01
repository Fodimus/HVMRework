local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, ...)
  local L1_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.show = L4_1
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.container
  A0_2.container = L3_2
  L3_2 = L2_2.thread
  if not L3_2 then
    L3_2 = application
    L3_2 = L3_2.thread
  end
  A0_2.thread = L3_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/item_show.nxa"
  if A2_2 then
    L5_2 = A2_2.scale
    if L5_2 then
      goto lbl_10
    end
  end
  L5_2 = 0.5
  ::lbl_10::
  L4_2.scale = L5_2
  L5_2 = A0_2.thread
  L4_2.thread = L5_2
  L5_2 = A0_2.container
  L4_2.scene = L5_2
  L3_2 = L3_2(L4_2)
  if A2_2 then
    L4_2 = A2_2.angle
    if L4_2 then
      L4_2 = Sandbox
      L4_2 = L4_2.modules
      L4_2 = L4_2.spine
      if L4_2 then
        L4_2 = L3_2.container
        L5_2 = L4_2
        L4_2 = L4_2.GetTransformModificator
        L4_2 = L4_2(L5_2)
        L5_2 = A2_2.angle
        L6_2 = math
        L6_2 = L6_2.pi
        L5_2 = L5_2 - L6_2
        L4_2.Angle = L5_2
      else
        L4_2 = L3_2.container
        L5_2 = L4_2
        L4_2 = L4_2.GetTransformModificator
        L4_2 = L4_2(L5_2)
        L5_2 = A2_2.angle
        L4_2.Angle = L5_2
      end
    end
  end
  L4_2 = L3_2.transform
  L4_2.Translate = A1_2
  L5_2 = L3_2
  L4_2 = L3_2.play
  L6_2 = "flash"
  L4_2(L5_2, L6_2)
end

L4_1.show = L5_1
L2_1.show_reward = L4_1
return L2_1
