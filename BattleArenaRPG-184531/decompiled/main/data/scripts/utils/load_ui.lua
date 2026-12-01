local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1()
  local L0_2, L1_2
  L0_2 = Sandbox
  L0_2 = L0_2.Container
  return L0_2()
end

L1_1.scene_factory = L2_1

function L2_1(A0_2)
  local L1_2
  L1_1.scene_factory = A0_2
end

L1_1.setSceneRootFactory = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = {}
  if A2_2 then
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = ui_event_sound
        L3_4 = A0_4
        L2_4 = A0_4.getUserString
        L4_4 = "ClickSound"
        L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
        L1_4(L2_4, L3_4, L4_4)
        L1_4 = A0_3
        L2_4 = A2_2
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonClick = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, ...)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = ui_event_sound
        L3_4 = A0_4
        L2_4 = A0_4.getUserString
        L4_4 = "PressSound"
        L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
        L1_4(L2_4, L3_4, L4_4)
        L1_4 = A0_3
        L2_4 = A2_2
        L3_4 = A0_4
        L4_4 = ...
        L1_4(L2_4, L3_4, L4_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonPressed = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, ...)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = A0_3
        L2_4 = A2_2
        L3_4 = A0_4
        L4_4 = ...
        L1_4(L2_4, L3_4, L4_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonReleased = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3
        L2_4 = A2_2
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      return L1_3
    end
    
    L5_2.EditSelectAccept = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3
        L2_4 = A2_2
        L3_4 = A0_4
        L1_4(L2_4, L3_4)
      end
      
      return L1_3
    end
    
    L5_2.EditAccept = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, A1_4, A2_4, A3_4)
        local L4_4, L5_4, L6_4
        L4_4 = MyGUI
        L4_4 = L4_4.MouseButton
        L4_4 = L4_4.Left
        if A3_4 == L4_4 then
          L4_4 = A0_3
          L5_4 = A2_2
          L6_4 = A0_4
          L4_4(L5_4, L6_4)
        end
      end
      
      return L1_3
    end
    
    L5_2.default = L6_2
  else
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = ui_event_sound
        L3_4 = A0_4
        L2_4 = A0_4.getUserString
        L4_4 = "ClickSound"
        L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
        L1_4(L2_4, L3_4, L4_4)
        L1_4 = A0_3
        L2_4 = A0_4
        L1_4(L2_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonClick = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, ...)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = ui_event_sound
        L3_4 = A0_4
        L2_4 = A0_4.getUserString
        L4_4 = "PressSound"
        L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
        L1_4(L2_4, L3_4, L4_4)
        L1_4 = A0_3
        L2_4 = A0_4
        L3_4, L4_4 = ...
        L1_4(L2_4, L3_4, L4_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonPressed = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, ...)
        local L1_4, L2_4, L3_4
        L1_4 = A0_3
        L2_4 = A0_4
        L3_4 = ...
        L1_4(L2_4, L3_4)
      end
      
      return L1_3
    end
    
    L5_2.MouseButtonReleased = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4)
        local L1_4, L2_4
        L1_4 = A0_3
        L2_4 = A0_4
        L1_4(L2_4)
      end
      
      return L1_3
    end
    
    L5_2.EditSelectAccept = L6_2
    
    function L6_2(A0_3)
      local L1_3
      
      function L1_3(A0_4, A1_4, A2_4, A3_4)
        local L4_4, L5_4
        L4_4 = MyGUI
        L4_4 = L4_4.MouseButton
        L4_4 = L4_4.Left
        if A3_4 == L4_4 then
          L4_4 = A0_3
          L5_4 = A0_4
          L4_4(L5_4)
        end
      end
      
      return L1_3
    end
    
    L5_2.default = L6_2
  end
  L6_2 = {}
  L7_2 = {}
  L7_2.event = "eventMouseButtonPressed"
  L7_2.event_name = "MouseButtonPressed"
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = ui_event_sound
    L3_3 = A0_3
    L2_3 = A0_3.getUserString
    L4_3 = "PressSound"
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L7_2.func = L8_2
  L6_2.MouseButtonClick = L7_2
  L7_2 = pairs
  L8_2 = A1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = type
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    if L12_2 == "function" then
      L12_2 = string
      L12_2 = L12_2.match
      L13_2 = L10_2
      L14_2 = "on_([%w_]+)_(%w+)"
      L12_2, L13_2 = L12_2(L13_2, L14_2)
      if L12_2 and L13_2 then
        L14_2 = L5_2[L13_2]
        if L14_2 then
          L14_2 = A3_2 or L14_2
          if not A3_2 then
            L14_2 = ""
          end
          L15_2 = L12_2
          L14_2 = L14_2 .. L15_2
          L16_2 = A0_2
          L15_2 = A0_2.findSkinWidget
          L17_2 = L14_2
          L15_2 = L15_2(L16_2, L17_2)
          if not L15_2 then
            if A4_2 then
              L16_2 = error
              L17_2 = "not found widget "
              L18_2 = L14_2
              L19_2 = " for bind function "
              L20_2 = L10_2
              L17_2 = L17_2 .. L18_2 .. L19_2 .. L20_2
              L16_2(L17_2)
            else
              L16_2 = log
              L16_2 = L16_2.error
              L17_2 = "[ui]"
              L18_2 = "not found widget "
              L19_2 = L14_2
              L20_2 = " for bind function "
              L21_2 = L10_2
              L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2
              L16_2(L17_2, L18_2)
            end
          elseif L15_2 then
            L16_2 = L5_2[L13_2]
            L17_2 = "event"
            L18_2 = L13_2
            L17_2 = L17_2 .. L18_2
            L17_2 = L15_2[L17_2]
            L18_2 = L15_2
            L19_2 = L16_2
            L20_2 = L11_2
            L19_2, L20_2, L21_2 = L19_2(L20_2)
            L17_2(L18_2, L19_2, L20_2, L21_2)
            L17_2 = L6_2[L13_2]
            if L17_2 then
              L18_2 = "on_"
              L19_2 = L12_2
              L20_2 = "_"
              L21_2 = L17_2.event_name
              L18_2 = L18_2 .. L19_2 .. L20_2 .. L21_2
              L18_2 = A1_2[L18_2]
              if not L18_2 then
                L19_2 = L17_2.event
                L19_2 = L15_2[L19_2]
                L20_2 = L15_2
                L21_2 = L17_2.func
                L19_2(L20_2, L21_2)
              end
            end
          end
      end
      elseif A4_2 then
        L14_2 = error
        L15_2 = "invalid bind function "
        L16_2 = L10_2
        L15_2 = L15_2 .. L16_2
        L14_2(L15_2)
      end
    end
  end
end

L1_1.bindEvents = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.eventWindowButtonPressed
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.eventWindowButtonPressed
    
    function L4_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = ui_event_sound
      L4_3 = A0_3
      L3_3 = A0_3.getUserString
      L5_3 = A1_3
      L6_3 = "ClickSound"
      L5_3 = L5_3 .. L6_3
      L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3, L5_3)
      L2_3(L3_3, L4_3, L5_3, L6_3)
      L2_3 = "on_window_"
      L3_3 = A1_3
      L4_3 = "_pressed"
      L2_3 = L2_3 .. L3_3 .. L4_3
      L3_3 = A1_2[L2_3]
      if L3_3 then
        L3_3 = A1_2[L2_3]
        L4_3 = A1_2
        L3_3(L4_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L1_1.bindWindowButtons = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.fullscreen
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.x
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.rect
    L4_2 = L4_2.y
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.position = L2_2
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.rect
    L4_2 = L4_2.h
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.size = L2_2
  else
    L2_2 = A1_2.align
    L3_2 = A1_2.size
    L4_2 = A1_2.position
    L5_2 = L2_2.isHStretch
    if L5_2 then
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.x
      L4_2.left = L5_2
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.w
      L3_2.width = L5_2
    end
    L5_2 = L2_2.isBottom
    if L5_2 then
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.y
      L6_2 = application
      L6_2 = L6_2.size
      L6_2 = L6_2.rect
      L6_2 = L6_2.h
      L5_2 = L5_2 + L6_2
      L6_2 = L3_2.height
      L5_2 = L5_2 - L6_2
      L4_2.top = L5_2
    end
    A1_2.size = L3_2
    A1_2.position = L4_2
  end
end

L1_1.updateLayoutSize = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.loadLayout
  L3_2 = A0_2.name
  L4_2 = A0_2.prefix
  L5_2 = A0_2.parent
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = #L1_2
  if L2_2 ~= 1 then
    L2_2 = error
    L3_2 = "layout must be constain one root widget"
    L2_2(L3_2)
  end
  L2_2 = L1_2[1]
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = L1_1.bindEvents
    L4_2 = L2_2
    L5_2 = A0_2.delegate
    L6_2 = nil
    L7_2 = A0_2.prefix
    L8_2 = true
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L3_2 = {}
  L4_2 = A0_2.subitems
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A0_2.subitems
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.container
      if L9_2 then
        L9_2 = assert
        L11_2 = L2_2
        L10_2 = L2_2.findWidget
        L12_2 = L8_2.container
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2, L12_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        if L9_2 then
          goto lbl_50
        end
      end
      L9_2 = L2_2
      ::lbl_50::
      L10_2 = MyGUI
      L10_2 = L10_2.LayoutManager
      L10_2 = L10_2.getInstancePtr
      L10_2 = L10_2()
      L11_2 = L10_2
      L10_2 = L10_2.loadLayout
      L12_2 = L8_2.layout
      L13_2 = A0_2.prefix
      L14_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = L10_2[1]
      L11_2 = L8_2.name
      if L11_2 then
        L11_2 = L8_2.name
        L3_2[L11_2] = L10_2
      end
      L11_2 = A0_2.delegate
      if L11_2 then
        L11_2 = L8_2.bind
        if L11_2 then
          L11_2 = L1_1.bindEvents
          L12_2 = L2_2
          L13_2 = A0_2.delegate
          L14_2 = nil
          L15_2 = A0_2.prefix
          L16_2 = true
          L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
        end
      end
    end
  end
  L4_2 = L1_1.updateLayoutSize
  L5_2 = A0_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L3_2 = nil
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L1_1.loadLayout = L2_1
return L1_1
