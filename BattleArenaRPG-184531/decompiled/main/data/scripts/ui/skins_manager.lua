local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()
L2_1 = {}
L1_1._classes = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._classes
  L3_2[A1_2] = A2_2
end

L1_1.register_class = L2_1
L2_1 = L0_1.class
L2_1 = L2_1()
L1_1.Base = L2_1
L2_1 = L1_1.Base

function L3_1(A0_2)
  local L1_2
end

L2_1._init = L3_1
L2_1 = L0_1.class
L3_1 = L1_1.Base
L2_1 = L2_1(L3_1)
L1_1.SpineBase = L2_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1._init = L3_1
L3_1 = L1_1.SpineBase

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A0_2.StateInfo
  L5_2 = A1_2
  return L4_2(L5_2)
end

L3_1.create_state = L4_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "initialize SpineSubSkin"
  L3_2(L4_2)
end

L2_1.initialize = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.attach
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.object
    L8_2 = L7_2
    L7_2 = L7_2.GetSlot
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.SelectAttachment
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.lua
  L4_2 = L3_2.animation
  if L4_2 then
    L4_2 = A1_2.state
    L5_2 = L4_2 or L5_2
    if L4_2 then
      L5_2 = L4_2.lua
    end
    if L5_2 then
      L6_2 = L5_2.animation
      if L6_2 then
        L6_2 = L5_2.animation
        L7_2 = L3_2.animation
        if L6_2 == L7_2 then
          L6_2 = L3_1
          L7_2 = A1_2
          L8_2 = L3_2
          L6_2(L7_2, L8_2)
          return
        end
      end
    end
    L6_2 = A1_2.controller
    L7_2 = L6_2
    L6_2 = L6_2.StartAnimation
    L8_2 = L3_2.animation
    L9_2 = L3_2.loop
    if not L9_2 then
      L9_2 = 1
    end
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = L3_1
    L7_2 = A1_2
    L8_2 = L3_2
    L6_2(L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.updateBones
    L6_2(L7_2)
  end
end

L2_1.set_state = L4_1
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.attribute
  L4_2 = "animation"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.as_string
  L4_2 = nil
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.animation = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.attribute
  L4_2 = "loop"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.as_int
  L4_2 = 1
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.loop = L2_2
  L2_2 = {}
  A0_2.attach = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.childs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.name
    L6_2 = L6_2(L7_2)
    if L6_2 == "Attach" then
      L6_2 = A0_2.attach
      L8_2 = L5_2
      L7_2 = L5_2.attribute
      L9_2 = "slot"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_2
      L7_2 = L7_2.as_string
      L7_2 = L7_2(L8_2)
      L9_2 = L5_2
      L8_2 = L5_2.attribute
      L10_2 = "attachment"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2
      L8_2 = L8_2.as_string
      L8_2 = L8_2(L9_2)
      L6_2[L7_2] = L8_2
    end
  end
end

L4_1._init = L5_1
L2_1.StateInfo = L4_1
L6_1 = L1_1
L5_1 = L1_1.register_class
L7_1 = "default"
L8_1 = L1_1.Base
L5_1(L6_1, L7_1, L8_1)
L6_1 = L1_1
L5_1 = L1_1.register_class
L7_1 = "spine"
L8_1 = L2_1
L5_1(L6_1, L7_1, L8_1)
L5_1 = {}
L5_1.SpineSubSkin = L2_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.attribute
  L4_2 = "type"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.as_string
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.attribute
  L5_2 = "class"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.as_string
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._classes
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = L5_1[L2_2]
  end
  if L4_2 then
    L5_2 = L4_2
    L6_2 = A1_2
    return L5_2(L6_2)
  else
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "unknown skin class "
    L7_2 = L3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
end

L1_1.create_subskin = L6_1
return L1_1
