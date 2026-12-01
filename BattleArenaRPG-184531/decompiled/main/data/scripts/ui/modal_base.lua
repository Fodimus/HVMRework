local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.load_ui"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L4_1.show_sound = "tap_gui"
L4_1.close_sound = "window_close"

function L5_1(A0_2)
  local L1_2
  A0_2.layout = nil
  L1_2 = Sandbox
  L1_2 = L1_2.ThreadsMgr
  L1_2 = L1_2()
  A0_2.thread = L1_2
  L1_2 = A0_2.thread
  L1_2.DropEmpty = false
  A0_2._showed = false
  L1_2 = L0_1.create_signal
  L1_2 = L1_2()
  A0_2._closed_signal = L1_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._showed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.set_visible_modal
    L3_2 = false
    L1_2(L2_2, L3_2)
    A0_2._showed = false
    L2_2 = A0_2
    L1_2 = A0_2.on_hide_modal
    L1_2(L2_2)
  end
end

L4_1.hide_modal = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.setVisibleSmooth
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.set_visible_modal = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_close
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.detachFromWidget
    L3_2 = "Modal"
    L1_2(L2_2, L3_2)
    L1_2 = MyGUI
    L1_2 = L1_2.InputManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.removeWidgetModal
    L3_2 = A0_2.root
    L1_2(L2_2, L3_2)
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L2_2 = L1_2
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.root
    L1_2(L2_2, L3_2)
    A0_2.root = nil
    A0_2._showed = false
    A0_2._faded = false
  end
  A0_2.closed = true
end

L4_1.drop_modal = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._showed
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.detachFromWidget
    L4_2 = "Modal"
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_visible_modal
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = MyGUI
    L2_2 = L2_2.InputManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.addWidgetModal
    L4_2 = A0_2.root
    L2_2(L3_2, L4_2)
    A0_2._showed = true
    A0_2._faded = false
  end
  L2_2 = L1_1.current_scene
  L3_2 = L2_2
  L2_2 = L2_2.on_modal_showed
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_show_modal
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.show_modal = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.on_show_modal = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.on_hide_modal = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._is_show_started
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.isTypeOf
    L4_2 = "Window"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.root
      L2_2 = L2_2.alpha
      if 1 <= L2_2 then
        A0_2._is_show_started = nil
      end
    else
      A0_2._is_show_started = nil
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_fullscreen
  return L1_2
end

L4_1.is_fullscreen = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.rect
  L3_2 = L3_2.x
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.w
  L5_2 = A0_2.root
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2 + L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.y
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.rect
  L5_2 = L5_2.h
  L6_2 = A0_2.root
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 + L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
end

L4_1.center_root = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = assert
  L2_2 = L2_1.loadLayout
  L3_2 = {}
  L4_2 = A0_2.layout
  L3_2.name = L4_2
  L4_2 = A0_2.prefix
  L3_2.prefix = L4_2
  L4_2 = A0_2.layout_subitems
  L3_2.subitems = L4_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.root = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.auto_bind
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.isTypeOf
    L4_2 = "BackgroundWidget"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = application
      L2_2 = L2_2.background_file
      L4_2 = L1_2
      L3_2 = L1_2.getUserString
      L5_2 = "Background"
      L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L1_2.background = L2_2
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.isUserString
  L4_2 = "Fullscreen"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.getUserString
    L4_2 = "Fullscreen"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 == "true" then
      L2_2 = A0_2.root
      L2_2 = L2_2.size
      A0_2.original_window_size = L2_2
      L2_2 = A0_2.root
      L3_2 = MyGUI
      L3_2 = L3_2.IntSize
      L4_2 = application
      L4_2 = L4_2.size
      L4_2 = L4_2.rect
      L4_2 = L4_2.w
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.h
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.size = L3_2
      L2_2 = A0_2.root
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = application
      L4_2 = L4_2.size
      L4_2 = L4_2.rect
      L4_2 = L4_2.x
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.y
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.position = L3_2
      L3_2 = A0_2
      L2_2 = A0_2.realign_controls
      L4_2 = A0_2.original_window_size
      L2_2(L3_2, L4_2)
      A0_2._is_fullscreen = true
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.center_root
    L2_2(L3_2)
    L2_2 = A0_2.root
    L2_2 = L2_2.eventClickOutside
    if L2_2 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.eventClickOutside
      
      function L4_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = A0_2._block_close
        if L1_3 then
          L1_3 = false
          return L1_3
        end
        L1_3 = A0_2.root
        L2_3 = L1_3
        L1_3 = L1_3.isUserString
        L3_3 = "OnOutsidePressed"
        L1_3 = L1_3(L2_3, L3_3)
        if not L1_3 then
          L1_3 = false
          return L1_3
        end
        L1_3 = A0_2._is_show_started
        if L1_3 then
          L1_3 = false
          return L1_3
        end
        L1_3 = A0_2.root
        L2_3 = L1_3
        L1_3 = L1_3.getUserString
        L3_3 = "OnOutsidePressed"
        L1_3 = L1_3(L2_3, L3_3)
        L3_3 = A0_3
        L2_3 = A0_3.findWindowButtonWidget
        L4_3 = L1_3
        L2_3 = L2_3(L3_3, L4_3)
        if not L2_3 then
          L3_3 = A0_2.root
          L4_3 = L3_3
          L3_3 = L3_3.findWidget
          L5_3 = L1_3
          L3_3 = L3_3(L4_3, L5_3)
          L2_3 = L3_3
        end
        if L2_3 then
          L3_3 = L2_3.enabled
          if L3_3 then
            L3_3 = L2_3.visible
            if L3_3 then
              goto lbl_43
            end
          end
          L3_3 = false
          return L3_3
        end
        ::lbl_43::
        L3_3 = "on_window_"
        L4_3 = L1_3
        L5_3 = "_pressed"
        L3_3 = L3_3 .. L4_3 .. L5_3
        L4_3 = A0_2[L3_3]
        if L4_3 then
          L4_3 = A0_2[L3_3]
          L5_3 = A0_2
          L4_3(L5_3)
          L4_3 = true
          return L4_3
        end
      end
      
      L2_2(L3_2, L4_2)
    end
    L2_2 = A0_2.root
    L2_2 = L2_2.eventWindowButtonPressed
    if L2_2 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.eventWindowButtonPressed
      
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
        L3_3 = A0_2[L2_3]
        if L3_3 then
          L3_3 = A0_2[L2_3]
          L4_3 = A0_2
          L3_3(L4_3)
        end
      end
      
      L2_2(L3_2, L4_2)
    end
  end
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
  L3_2 = A0_2
  L2_2 = A0_2.set_visible_modal
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.advisor
  L3_2 = L2_2
  L2_2 = L2_2.close
  L2_2(L3_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L1_2 = L1_2.caption
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "Button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "Caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.size
  L4_2 = L4_2.width
  L5_2 = fonts
  L6_2 = L3_2.fontName
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.GetTextWidth
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2.position
  L6_2 = L6_2.left
  L7_2 = L4_2 - L5_2
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 + L5_2
  L7_2 = L2_2.position
  L7_2 = L7_2.left
  if L6_2 > L7_2 then
    L6_2 = {}
    L7_2 = L2_2.position
    L7_2 = L7_2.left
    L8_2 = L3_2.position
    L8_2 = L8_2.left
    L7_2 = L7_2 - L8_2
    L8_2 = L3_2.size
    L8_2 = L8_2.height
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L3_2.size = L6_2
  end
end

L4_1.align_window_title = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.realign_controls = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_fullscreen
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.root
    if L1_2 then
      L1_2 = A0_2.root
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
      L1_2.size = L2_2
      L1_2 = A0_2.root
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
      L1_2.position = L2_2
  end
  else
    L1_2 = A0_2.root
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.center_root
      L1_2(L2_2)
    end
  end
end

L4_1.on_screen_resize = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.last_vis_rect
  if L2_2 then
    L2_2 = A0_2.last_vis_rect
    L2_2 = L2_2[4]
    L3_2 = A0_2.screen_visible_rect
    L3_2 = L3_2[4]
    if L2_2 == L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.screen_visible_rect
  A0_2.last_vis_rect = L2_2
  L2_2 = A0_2.keyboard_focus_widget
  L2_2 = L2_2.height
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = A0_2.last_vis_rect
  L4_2 = L4_2[2]
  L5_2 = A0_2.last_vis_rect
  L5_2 = L5_2[4]
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 - L2_2
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.root
  L5_2 = {}
  L6_2 = A0_2.root
  L6_2 = L6_2.position
  L6_2 = L6_2.left
  L7_2 = L3_2 + A1_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = true
  return L4_2
end

L4_1.modal_moved_up = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.screen_visible_rect
  if not L1_2 then
    return
  end
  L1_2 = A0_2.keyboard_focus_widget
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "check_need_move"
    L3_2 = "empty keyboard_focus_widget"
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.center_root
    L1_2(L2_2)
  else
    L1_2 = A0_2.keyboard_focus_widget
    L1_2 = L1_2.absoluteTop
    L2_2 = A0_2.keyboard_focus_widget
    L2_2 = L2_2.height
    L3_2 = A0_2.root
    L3_2 = L3_2.absoluteTop
    L3_2 = L1_2 - L3_2
    L4_2 = math
    L4_2 = L4_2.max
    L5_2 = A0_2.screen_visible_rect
    L5_2 = L5_2[2]
    L6_2 = A0_2.screen_visible_rect
    L6_2 = L6_2[4]
    L5_2 = L5_2 + L6_2
    L5_2 = L5_2 - L2_2
    L6_2 = 0
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = application
    L5_2 = L5_2.size
    L5_2 = L5_2.rect
    L5_2 = L5_2.y
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.rect
    L6_2 = L6_2.h
    L7_2 = A0_2.root
    L7_2 = L7_2.size
    L7_2 = L7_2.height
    L6_2 = L6_2 - L7_2
    L6_2 = L6_2 * 0.5
    L5_2 = L5_2 + L6_2
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = L5_2
    L8_2 = L4_2 - L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "check_need_move"
    L9_2 = A0_2.root
    L9_2 = L9_2.left
    L10_2 = L4_2
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = {}
    L8_2 = A0_2.root
    L8_2 = L8_2.left
    L9_2 = L6_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A0_2.root
    L8_2.position = L7_2
  end
end

L4_1.check_need_move = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[modal]"
  L4_2 = "on_visible_rect_changed"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.screen_visible_rect
  A0_2.last_vis_rect = L2_2
  A0_2.screen_visible_rect = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.check_need_move
  L2_2(L3_2)
end

L4_1.on_visible_rect_changed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  if not L2_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.isMyChild
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.keyboard_focus_widget = A1_2
  else
    A0_2.keyboard_focus_widget = nil
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_need_move
  L2_2(L3_2)
end

L4_1.on_keyboard_focus_changed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2._is_show_started = true
  L2_2 = L1_1.current_scene
  L4_2 = L2_2
  L3_2 = L2_2.show_modal
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  A0_2._showed = true
  A0_2.closed = false
  L3_2 = A0_2._closed_signal
  L4_2 = L3_2
  L3_2 = L3_2.Reset
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.on_show
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update
  L5_2 = 0
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.on_modal_showed
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  if A1_2 then
    L4_2 = A1_2.sound
    if L4_2 then
      goto lbl_30
    end
    L4_2 = A1_2.mute
    if L4_2 then
      goto lbl_30
    end
  end
  L3_2 = A0_2.show_sound
  goto lbl_36
  ::lbl_30::
  if A1_2 then
    L4_2 = A1_2.sound
    if L4_2 then
      L3_2 = A1_2.sound
    end
  end
  ::lbl_36::
  L4_2 = ui_event_sound
  L5_2 = L3_2
  L4_2(L5_2)
end

L4_1.show = L5_1

function L5_1(A0_2, ...)
  local L1_2
end

L4_1.on_close = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._block_close
  if L2_2 then
    return
  end
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_close
  L2_2(L3_2)
  A0_2.closed = true
  L2_2 = A0_2._closed_signal
  L3_2 = L2_2
  L2_2 = L2_2.Emmit
  L2_2(L3_2)
  L2_2 = A0_2.scene
  if L2_2 then
    L2_2 = A0_2.scene
    L3_2 = L2_2
    L2_2 = L2_2.pop_modal
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.destroy_modal
  L2_2(L3_2)
  L2_2 = nil
  if A1_2 then
    L3_2 = A1_2.sound
    if L3_2 then
      goto lbl_35
    end
    L3_2 = A1_2.mute
    if L3_2 then
      goto lbl_35
    end
  end
  L2_2 = A0_2.close_sound
  goto lbl_41
  ::lbl_35::
  if A1_2 then
    L3_2 = A1_2.sound
    if L3_2 then
      L2_2 = A1_2.sound
    end
  end
  ::lbl_41::
  L3_2 = ui_event_sound
  L4_2 = L2_2
  L3_2(L4_2)
end

L4_1.close = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.destroySmooth
  L1_2(L2_2)
end

L4_1.destroy_modal = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._closed_signal
  L2_2 = L1_2
  L1_2 = L1_2.Wait
  L1_2(L2_2)
end

L4_1.wait_close = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = L2_1.bindEvents
    L3_2 = A1_2
    L4_2 = A0_2.__index
    L5_2 = A0_2
    L6_2 = nil
    L7_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L2_2 = L2_1.bindEvents
    L3_2 = A0_2.root
    L4_2 = A0_2.__index
    L5_2 = A0_2
    L6_2 = nil
    L7_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L4_1.auto_bind = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.process_event = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.process_event
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.process_events = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.on_app_deactivated = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.isUserString
  L3_2 = "OnBackPressed"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.getUserString
  L3_2 = "OnBackPressed"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.isTypeOf
  L5_2 = "MissclickWindow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWindowButtonWidget
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  if not L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.enabled
  if L3_2 then
    L3_2 = L2_2.visible
    if L3_2 then
      goto lbl_49
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_49::
  L3_2 = A0_2._is_show_started
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = "on_window_"
  L4_2 = L1_2
  L5_2 = "_pressed"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = A0_2[L3_2]
  if L4_2 then
    L4_2 = A0_2[L3_2]
    L5_2 = A0_2
    L4_2(L5_2)
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L4_1.on_back_pressed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._scene_container
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "effects_scene"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.upLayerItem
      L2_2(L3_2)
    end
    L2_2 = A0_2._scene_container
    return L2_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "effects_scene"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.clientWidget
    if not L2_2 then
      L2_2 = A0_2.root
    end
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.createWidgetS
    L5_2 = MyGUI
    L5_2 = L5_2.WidgetStyle
    L5_2 = L5_2.Overlapped
    L6_2 = "SceneObjectWidget"
    L7_2 = "ng_common_object"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = L2_2.absoluteLeft
    L9_2 = -L9_2
    L10_2 = L2_2.absoluteTop
    L10_2 = -L10_2
    L11_2 = application
    L11_2 = L11_2.size
    L11_2 = L11_2.width
    L12_2 = application
    L12_2 = L12_2.size
    L12_2 = L12_2.height
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L10_2 = "Stretch"
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.getLayerName
    L10_2 = L10_2(L11_2)
    L11_2 = "effects_scene"
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L1_2 = L3_2
    L1_2.inheritsPick = true
  end
  L3_2 = L1_2
  L2_2 = L1_2.upLayerItem
  L2_2(L3_2)
  L2_2 = A0_2._scene_container
  if not L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.ContainerBlend
    L2_2 = L2_2()
  end
  A0_2._scene_container = L2_2
  L1_2.object = L2_2
  return L2_2
end

L4_1.get_effects_scene = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.closed
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "effects_scene"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.upLayerItem
      L2_2(L3_2)
    end
  end
end

L4_1.up_effect_scene = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.closed
  if L1_2 then
    L1_2 = "Main"
    return L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.getLayerName
  return L1_2(L2_2)
end

L4_1.get_effect_layer = L5_1

function L5_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.root
    if L1_2 then
      L1_2 = A0_2.root
      L1_2 = L1_2.alpha
      if not (L1_2 < 1) then
        break
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L4_1.wait_show_animation = L5_1

function L5_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.root
    if not L1_2 then
      break
    end
    L1_2 = A0_2.root
    L1_2 = L1_2.alpha
    if not (0 < L1_2) then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L4_1.wait_close_animation = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_window_close_pressed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2.size = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.center_root
  L2_2(L3_2)
end

L4_1.resize = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "function" then
    L3_2 = Sandbox
    L3_2 = L3_2.LuaThread
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L2_2 = A1_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.Update
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L4_1.start_thread = L5_1
return L4_1
