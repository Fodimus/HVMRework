local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.load_ui"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L4_1.stack = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L1_1.current_scene
  if not L1_2 then
    return
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "show message_box"
  L1_2(L2_2)
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.show_fade
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = {}
  end
  L3_2 = {}
  L4_2 = L3_1.create_signal
  L4_2 = L4_2()
  L3_2._close_signal = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L3_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L3_3 = "ok"
    L1_3(L2_3, L3_3)
  end
  
  L3_2.on_ok_MouseButtonClick = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L3_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L3_3 = "cancel"
    L1_3(L2_3, L3_3)
  end
  
  L3_2.on_cancel_MouseButtonClick = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L3_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L3_3 = nil
    L1_3(L2_3, L3_3)
  end
  
  L3_2.on_Button_MouseButtonClick = L4_2
  L4_2 = L0_1.loadLayout
  L5_2 = {}
  L5_2.name = "ui/common/message_box.layout"
  L6_2 = main
  L5_2.parent = L6_2
  L5_2.delegate = L3_2
  L4_2 = L4_2(L5_2)
  L1_2 = L4_2
  L4_2 = L2_2.top_layer
  if L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.LayerManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.attachToLayerNode
    L6_2 = "TutorialPopups"
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L3_2._widget = L1_2
  L4_2 = L2_2.with_close
  L3_2._has_close_button = L4_2
  L4_2 = type
  L5_2 = L2_2.with_close
  L4_2 = L4_2(L5_2)
  if L4_2 == "nil" then
    L4_2 = L2_2.on_close
    L4_2 = not L4_2
    L4_2 = not L4_2
    L3_2._has_close_button = L4_2
  end
  L4_2 = L2_2.layer
  if L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.LayerManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.attachToLayerNode
    L6_2 = L2_2.layer
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "buttons"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "cancel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "ok"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "text"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "items_text_contr"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "items_text"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.findWidget
  L12_2 = "items_img"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.disable_outside
  if not L11_2 then
    L12_2 = L1_2
    L11_2 = L1_2.eventClickOutside
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = require
      L1_3 = "client.context"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3.instance
      L1_3 = L1_3.tutorial
      L2_3 = L1_3
      L1_3 = L1_3.is_active
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        L1_3 = L2_2.outside
        if L1_3 then
          L1_3 = L3_2
          L2_3 = L1_3
          L1_3 = L1_3.close
          L3_3 = L2_2.outside
          L1_3(L2_3, L3_3)
        else
          L1_3 = L3_2
          L2_3 = L1_3
          L1_3 = L1_3.cancel
          L1_3(L2_3)
        end
      end
    end
    
    L11_2(L12_2, L13_2)
  end
  L11_2 = L3_2._has_close_button
  if not L11_2 then
    L12_2 = L1_2
    L11_2 = L1_2.findSkinWidget
    L13_2 = "Caption"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2.position
    L13_2 = L1_2.size
    L13_2 = L13_2.width
    L14_2 = L11_2.size
    L14_2 = L14_2.width
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 / 2
    L12_2.left = L13_2
    L11_2.position = L12_2
    L14_2 = L1_2
    L13_2 = L1_2.findSkinWidget
    L15_2 = "Button"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  end
  L11_2 = 0
  L12_2 = L2_2.caption
  if L12_2 then
    L12_2 = L2_2.caption
    L1_2.caption = L12_2
  else
    L11_2 = -28
    L11_2 = -13
  end
  L12_2 = L2_2.text
  if L12_2 then
    L12_2 = L7_2.position
    L13_2 = L2_2.caption
    if L13_2 then
      L13_2 = 0
      if L13_2 then
        goto lbl_134
      end
    end
    L13_2 = -6
    ::lbl_134::
    L14_2 = L12_2.top
    L14_2 = L14_2 + L11_2
    L14_2 = L14_2 + L13_2
    L12_2.top = L14_2
    L7_2.position = L12_2
    L14_2 = L2_2.text
    L7_2.caption = L14_2
    L14_2 = L7_2.size
    L15_2 = L7_2.textSize
    L16_2 = L1_2.height
    L17_2 = L14_2.height
    L16_2 = L16_2 - L17_2
    L17_2 = L15_2.height
    L16_2 = L16_2 + L17_2
    L17_2 = application
    L17_2 = L17_2.size
    L17_2 = L17_2.height
    if L16_2 > L17_2 then
      L16_2 = application
      L16_2 = L16_2.size
      L16_2 = L16_2.height
      L17_2 = L1_2.height
      L18_2 = L14_2.height
      L17_2 = L17_2 - L18_2
      L16_2 = L16_2 - L17_2
      L15_2.height = L16_2
    end
    L16_2 = L15_2.height
    L16_2 = L11_2 + L16_2
    L17_2 = L14_2.height
    L11_2 = L16_2 - L17_2
    L16_2 = L15_2.height
    L14_2.height = L16_2
    L7_2.size = L14_2
  else
    L7_2.visible = false
    L12_2 = L7_2.size
    L12_2 = L12_2.height
    L12_2 = L11_2 - L12_2
    L11_2 = L12_2 - 8
  end
  L12_2 = L2_2.count_items
  if L12_2 then
    L12_2 = L2_2.img_path
    if L12_2 then
      L8_2.visible = true
      L12_2 = L2_2.count_items
      L9_2.caption = L12_2
      L12_2 = application
      L12_2 = L12_2.resources
      L13_2 = L12_2
      L12_2 = L12_2.GetDelayedImage
      L14_2 = L2_2.img_path
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.image = L12_2
      L12_2 = L7_2.position
      L13_2 = L12_2.top
      L14_2 = L7_2.size
      L14_2 = L14_2.height
      L13_2 = L13_2 + L14_2
      L12_2.top = L13_2
      L8_2.position = L12_2
    end
  end
  L12_2 = L2_2.cancel
  L13_2 = true
  L14_2 = 0
  L15_2 = nil
  L6_2.visible = L13_2
  L5_2.visible = L12_2
  if L13_2 then
    L15_2 = L6_2
    L14_2 = L14_2 + 1
    L16_2 = L2_2.on_ok
    if not L16_2 then
      L16_2 = L2_2.on
      L2_2.on_ok = L16_2
    end
    L16_2 = L2_2.ok
    if L16_2 then
      L16_2 = L2_2.ok
      L16_2 = L16_2.red
      if L16_2 then
        L16_2 = L2_1.change_button_skin
        L17_2 = L6_2
        L18_2 = "nx_common_red_button"
        L16_2(L17_2, L18_2)
      else
        L16_2 = L2_2.ok
        L16_2 = L16_2.gold
        if L16_2 then
          L16_2 = L2_1.change_button_skin
          L17_2 = L6_2
          L18_2 = "nx_common_gold_button"
          L16_2(L17_2, L18_2)
        end
      end
      L16_2 = L2_2.ok
      L16_2 = L16_2.text
      if L16_2 then
        L16_2 = L2_2.ok
        L16_2 = L16_2.text
        L6_2.caption = L16_2
      else
      end
    end
  end
  if L12_2 then
    L15_2 = L5_2
    L14_2 = L14_2 + 1
    L16_2 = L2_2.cancel
    L16_2 = L16_2.red
    if L16_2 then
      L16_2 = L2_1.change_button_skin
      L17_2 = L5_2
      L18_2 = "nx_common_red_button"
      L16_2(L17_2, L18_2)
    end
    L16_2 = L2_2.cancel
    L16_2 = L16_2.text
    if L16_2 then
      L16_2 = L2_2.cancel
      L16_2 = L16_2.text
      L5_2.caption = L16_2
    else
    end
  end
  if L14_2 == 1 then
    L16_2 = L15_2.position
    L17_2 = L4_2.size
    L17_2 = L17_2.width
    L17_2 = L17_2 / 2
    L18_2 = L15_2.size
    L18_2 = L18_2.width
    L18_2 = L18_2 / 2
    L17_2 = L17_2 - L18_2
    L16_2.left = L17_2
    L15_2.position = L16_2
  end
  if L14_2 then
    L16_2 = L4_2.position
    L17_2 = L16_2.top
    L17_2 = L17_2 + L11_2
    L16_2.top = L17_2
    L4_2.position = L16_2
  else
    L16_2 = L4_2.size
    L16_2 = L16_2.height
    L16_2 = L11_2 - L16_2
    L11_2 = L16_2 - 8
  end
  L16_2 = L1_2.size
  L17_2 = L16_2.height
  L17_2 = L17_2 + L11_2
  L16_2.height = L17_2
  L1_2.size = L16_2
  L17_2 = L1_2.position
  L18_2 = application
  L18_2 = L18_2.size
  L18_2 = L18_2.height
  L18_2 = L18_2 / 2
  L19_2 = L16_2.height
  L19_2 = L19_2 / 2
  L18_2 = L18_2 - L19_2
  L17_2.top = L18_2
  L18_2 = application
  L18_2 = L18_2.size
  L18_2 = L18_2.width
  L18_2 = L18_2 / 2
  L19_2 = L16_2.width
  L19_2 = L19_2 / 2
  L18_2 = L18_2 - L19_2
  L17_2.left = L18_2
  L1_2.position = L17_2
  L16_2 = MyGUI
  L16_2 = L16_2.InputManager
  L16_2 = L16_2.getInstancePtr
  L16_2 = L16_2()
  L17_2 = L16_2
  L16_2 = L16_2.addWidgetModal
  L18_2 = L1_2
  L16_2(L17_2, L18_2)
  L1_2.visible = false
  L17_2 = L1_2
  L16_2 = L1_2.setVisibleSmooth
  L18_2 = true
  L16_2(L17_2, L18_2)
  L16_2 = L3_2
  L17_2 = L4_1.stack
  L18_2 = L4_1.stack
  L18_2 = #L18_2
  L17_2 = L17_2[L18_2]
  if L17_2 then
    L18_2 = L17_2._widget
    L19_2 = L18_2
    L18_2 = L18_2.setVisibleSmooth
    L20_2 = false
    L18_2(L19_2, L20_2)
  end
  L18_2 = table
  L18_2 = L18_2.insert
  L19_2 = L4_1.stack
  L20_2 = L3_2
  L18_2(L19_2, L20_2)
  
  function L18_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A0_3.closed
    if L2_3 then
      return
    end
    L2_3 = L17_2
    if L2_3 then
      L2_3 = log
      L2_3 = L2_3.info
      L3_3 = "close message_box"
      L2_3(L3_3)
      L2_3 = L17_2._widget
      L3_3 = L2_3
      L2_3 = L2_3.setVisibleSmooth
      L4_3 = true
      L2_3(L3_3, L4_3)
      L2_3 = MyGUI
      L2_3 = L2_3.InputManager
      L2_3 = L2_3.getInstancePtr
      L2_3 = L2_3()
      L3_3 = L2_3
      L2_3 = L2_3.addWidgetModal
      L4_3 = L17_2._widget
      L2_3(L3_3, L4_3)
    end
    L2_3 = ipairs
    L3_3 = L4_1.stack
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      if L6_3 == A0_3 then
        L7_3 = table
        L7_3 = L7_3.remove
        L8_3 = L4_1.stack
        L9_3 = L5_3
        L7_3(L8_3, L9_3)
        break
      end
    end
    L2_3 = L1_1
    L3_3 = L2_3
    L2_3 = L2_3.hide_fade
    L2_3(L3_3)
    A0_3.closed = true
    L2_3 = A0_3._close_signal
    L3_3 = L2_3
    L2_3 = L2_3.Emmit
    L2_3(L3_3)
    A0_3.result = A1_3
    L2_3 = false
    L3_3 = nil
    if A1_3 then
      L4_3 = L2_2[A1_3]
      L2_3 = L4_3 or L2_3
      if L4_3 then
        L2_3 = L4_3.mute
      end
      L3_3 = L4_3 or L3_3
      if L4_3 then
        L3_3 = L4_3.sound
      end
      if L4_3 then
        L5_3 = L4_3.on
        if L5_3 then
          L5_3 = L4_3.on
          L5_3()
        end
      end
    end
    L4_3 = L2_2.on_close
    if L4_3 then
      L4_3 = L2_2.on_close
      L4_3()
    end
    if L3_3 or not L2_3 then
      if not L3_3 then
        L3_3 = "window_close"
      end
      L4_3 = ui_event_sound
      L5_3 = L3_3
      L4_3(L5_3)
    end
    L4_3 = L1_2
    L5_3 = L4_3
    L4_3 = L4_3.destroySmooth
    L4_3(L5_3)
  end
  
  L3_2.close = L18_2
  
  function L18_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3._has_close_button
    if L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.close
      L3_3 = nil
      L1_3(L2_3, L3_3)
    else
      L1_3 = L12_2
      if L1_3 then
        L1_3 = L3_2
        L2_3 = L1_3
        L1_3 = L1_3.close
        L3_3 = "cancel"
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L3_2.cancel = L18_2
  
  function L18_2(A0_3)
    local L1_3
  end
  
  L3_2.show = L18_2
  
  function L18_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._close_signal
    L2_3 = L1_3
    L1_3 = L1_3.Wait
    L1_3(L2_3)
  end
  
  L3_2.wait_close = L18_2
  return L16_2
end

L4_1.show = L5_1

function L5_1()
  local L0_2, L1_2
  L0_2 = next
  L1_2 = L4_1.stack
  L0_2 = L0_2(L1_2)
  L0_2 = not L0_2
  L0_2 = not L0_2
  return L0_2
end

L4_1.is_active = L5_1

function L5_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = next
  L1_2 = L4_1.stack
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = L4_1.stack
    L1_2 = L4_1.stack
    L1_2 = #L1_2
    L0_2 = L0_2[L1_2]
    L1_2 = MyGUI
    L1_2 = L1_2.InputManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.addWidgetModal
    L3_2 = L0_2._widget
    L1_2(L2_2, L3_2)
    L1_2 = true
    return L1_2
  end
  L0_2 = false
  return L0_2
end

L4_1.pop_to_top = L5_1

function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L4_1.stack
  L1_2 = L4_1.stack
  L1_2 = #L1_2
  L0_2 = L0_2[L1_2]
  if L0_2 then
    L1_2 = L0_2._widget
    L2_2 = MyGUI
    L2_2 = L2_2.InputManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.getTopModalWidget
    L2_2 = L2_2(L3_2)
    if L1_2 == L2_2 then
      L2_2 = L0_2
      L1_2 = L0_2.cancel
      L1_2(L2_2)
      L1_2 = L0_2.closed
      if not L1_2 then
        L1_2 = L0_2._widget
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "ok"
        L1_2 = L1_2(L2_2, L3_2)
        if L1_2 then
          L2_2 = L1_2.visible
          if L2_2 then
            L2_2 = L1_2.enabled
            if L2_2 then
              L3_2 = L0_2
              L2_2 = L0_2.close
              L4_2 = "ok"
              L2_2(L3_2, L4_2)
            end
          end
        end
      end
    end
    L1_2 = true
    return L1_2
  end
end

L4_1.try_close_current = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.show
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.wait_close
  L2_2(L3_2)
  L2_2 = L1_2.result
  return L2_2
end

L4_1.show_and_wait = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.show_system
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2._close_signal
  L3_2 = L2_2
  L2_2 = L2_2.Wait
  L2_2(L3_2)
end

L4_1.show_and_wait_system = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.caption
  L1_2.caption = L2_2
  L2_2 = A0_2.text
  if not L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.ERROR
  end
  L1_2.text = L2_2
  L2_2 = A0_2.button
  if not L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.OK
  end
  L1_2.btn = L2_2
  L2_2 = L3_1.create_signal
  L2_2 = L2_2()
  L1_2._close_signal = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.popup
    if L1_3 then
      L1_3 = A0_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
      A0_3.popup = nil
    end
    A0_3.closed = true
    L1_3 = A0_3._close_signal
    L2_3 = L1_3
    L1_3 = L1_3.Emmit
    L1_3(L2_3)
  end
  
  L1_2.close = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    A0_3.closed = true
    L1_3 = A0_3._close_signal
    L2_3 = L1_3
    L1_3 = L1_3.Emmit
    L1_3(L2_3)
  end
  
  L1_2.on_cancel = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    A0_3.closed = true
    L1_3 = A0_3._close_signal
    L2_3 = L1_3
    L1_3 = L1_3.Emmit
    L1_3(L2_3)
  end
  
  L1_2.on_close = L2_2
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.ShowPopup
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L4_1.show_system = L5_1
return L4_1
