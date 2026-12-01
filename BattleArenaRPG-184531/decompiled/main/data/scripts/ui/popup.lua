local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[popup] show popup, now count "
  L4_2 = L3_1
  L4_2 = #L4_2
  L2_2(L3_2, L4_2)
  A0_2.config = A1_2
  if A1_2 then
    L2_2 = A1_2.layout
    if L2_2 then
      goto lbl_14
    end
  end
  L2_2 = "ui/common/popup.layout"
  ::lbl_14::
  A0_2.layout = L2_2
  L2_2 = A1_2.on_cancel
  if L2_2 then
    A0_2.layout = "ui/common/popup_cancel.layout"
  end
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.show_fade
  L2_2(L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = nil
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.root = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.text
  if not L3_2 then
    L3_2 = TRSTR
    L3_2 = L3_2.WAIT
  end
  L2_2.caption = L3_2
  L2_2 = A1_2.on_cancel
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "cancel_button"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A1_2.mute_cancel
    L5_2 = L2_2
    L4_2 = L2_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L3_2
      if not L0_3 then
        L0_3 = ui_event_sound
        L1_3 = L2_2
        L2_3 = L1_3
        L1_3 = L1_3.getUserString
        L3_3 = "ClickSound"
        L1_3, L2_3, L3_3 = L1_3(L2_3, L3_3)
        L0_3(L1_3, L2_3, L3_3)
      end
      L0_3 = A0_2.config
      L0_3 = L0_3.on_cancel
      L0_3()
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = L3_1
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.addWidgetModal
  L4_2 = A0_2.root
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L5_2 = A0_2.root
  L5_2 = L5_2.width
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L6_2 = A0_2.root
  L6_2 = L6_2.height
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 * 0.5
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L2_2 = A1_2.delay
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    
    function L4_2()
      local L0_3, L1_3, L2_3
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L1_3 = A1_2.delay
      L0_3(L1_3)
      L0_3 = A0_2.root
      if L0_3 then
        L0_3 = A0_2.root
        L1_3 = L0_3
        L0_3 = L0_3.setVisibleSmooth
        L2_3 = true
        L0_3(L1_3, L2_3)
      end
      while true do
        L0_3 = A0_2.root
        if not L0_3 then
          break
        end
        L0_3 = A1_2.wait
        if not L0_3 then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
        L0_3 = A1_2.wait
        L0_3 = L0_3()
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.close
          L0_3(L1_3)
          return
        end
      end
    end
    
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.setVisibleSmooth
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = A1_2.wait
    if L2_2 then
      L2_2 = application
      L2_2 = L2_2.thread
      L3_2 = L2_2
      L2_2 = L2_2.AddThread
      
      function L4_2()
        local L0_3, L1_3
        while true do
          L0_3 = A0_2.root
          if not L0_3 then
            break
          end
          L0_3 = coroutine
          L0_3 = L0_3.yield
          L0_3()
          L0_3 = A1_2.wait
          L0_3 = L0_3()
          if L0_3 then
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.close
            L0_3(L1_3)
            return
          end
        end
      end
      
      L2_2(L3_2, L4_2)
    end
  end
end

L2_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = A1_2
end

L2_1.update_text = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[popup] try close popup, now count "
  L3_2 = L3_1
  L3_2 = #L3_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = ipairs
    L2_2 = L3_1
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      if L5_2 == A0_2 then
        L6_2 = table
        L6_2 = L6_2.remove
        L7_2 = L3_1
        L8_2 = L4_2
        L6_2(L7_2, L8_2)
        break
      end
    end
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "[popup] close popup, now count "
    L3_2 = L3_1
    L3_2 = #L3_2
    L1_2(L2_2, L3_2)
    L1_2 = L1_1
    L2_2 = L1_2
    L1_2 = L1_2.hide_fade
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.destroySmooth
    L1_2(L2_2)
    A0_2.root = nil
    L1_2 = A0_2.config
    if L1_2 then
      L1_2 = A0_2.config
      L1_2 = L1_2.on_close
      if L1_2 then
        L1_2 = A0_2.config
        L1_2 = L1_2.on_close
        L2_2 = A0_2
        L1_2(L2_2)
        L1_2 = A0_2.config
        L1_2.on_close = nil
      end
    end
  end
end

L2_1.close = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = {}
  end
  return L1_2(L2_2)
end

L2_1.show = L4_1

function L4_1()
  local L0_2, L1_2
  L0_2 = next
  L1_2 = L3_1
  L0_2 = L0_2(L1_2)
  L0_2 = not L0_2
  L0_2 = not L0_2
  return L0_2
end

L2_1.is_active = L4_1

function L4_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = next
  L1_2 = L3_1
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = L3_1
    L0_2 = #L0_2
    L0_2 = L3_1[L0_2]
    L1_2 = MyGUI
    L1_2 = L1_2.InputManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.addWidgetModal
    L3_2 = L0_2.root
    L1_2(L2_2, L3_2)
    L1_2 = true
    return L1_2
  end
  L0_2 = false
  return L0_2
end

L2_1.pop_to_top = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L1_2.title = ""
  L2_2 = A0_2.text
  if not L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.WAIT
  end
  L1_2.text = L2_2
  L2_2 = A0_2.cancel_text
  if not L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.CANCEL
  end
  L1_2.btn = L2_2
  L2_2 = A0_2.on_close
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.popup
    if L1_3 then
      L1_3 = A0_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
      A0_3.popup = nil
    end
    L1_3 = L2_2
    if L1_3 then
      L1_3 = L2_2
      L2_3 = L1_2
      L1_3(L2_3)
      L1_3 = nil
      L2_2 = L1_3
    end
  end
  
  L1_2.close = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = "system_popup cancel"
    L1_3(L2_3)
    L1_3 = A0_2.on_cancel
    if L1_3 then
      L1_3 = A0_2.on_cancel
      L1_3()
    end
    L1_3 = L2_2
    if L1_3 then
      L1_3 = L2_2
      L2_3 = L1_2
      L1_3(L2_3)
      L1_3 = nil
      L2_2 = L1_3
    end
  end
  
  L1_2.on_cancel = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2
    if L1_3 then
      L1_3 = L2_2
      L2_3 = L1_2
      L1_3(L2_3)
      L1_3 = nil
      L2_2 = L1_3
    end
  end
  
  L1_2.on_close = L3_2
  L3_2 = application
  L3_2 = L3_2.app
  L4_2 = L3_2
  L3_2 = L3_2.ShowPopup
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  return L1_2
end

L2_1.show_system = L4_1
return L2_1
