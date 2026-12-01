local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.scroll_bar"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L2_1.images_prefix = nil
L2_1.background_name = nil
L2_1.bounds = 150

function L3_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerScroll
  L1_2 = L1_2()
  A0_2._container = L1_2
  A0_2._wheel_scroll_speed = 1
  L1_2 = {}
  A0_2._active_actions = L1_2
  L1_2 = application
  L1_2 = L1_2.desktop_ui
  if L1_2 then
    L1_2 = L1_1
    L2_2 = A0_2._container
    L1_2 = L1_2(L2_2)
    A0_2._scroll_bar = L1_2
  end
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._container
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._background
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._scroll_bar
  if L1_2 then
    L1_2 = A0_2._scroll_bar
    L2_2 = L1_2
    L1_2 = L1_2.put_to_scene
    L3_2 = A0_2.root_container
    L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.init_scroll
  L3_2 = A0_2._background
  L3_2 = L3_2.Width
  L4_2 = A0_2._background
  L4_2 = L4_2.Height
  L1_2(L2_2, L3_2, L4_2)
end

L2_1.present = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._container
  L2_2 = L2_2.ViewPos
  A1_2.pos = L2_2
end

L2_1.store_state = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._container
  L3_2 = A1_2.pos
  L2_2.ViewPos = L3_2
end

L2_1.restore_state = L3_1

function L3_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = _container
  if L1_2 then
    L1_2 = A0_2._container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L2_1.discard = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.max_height = A2_2
  A0_2.max_width = A1_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L3_2 = L3_2 / A2_2
  A0_2.scale = L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.scale
  L3_2 = L3_2 / L4_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L5_2 = A0_2.scale
  L4_2 = L4_2 / L5_2
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.scale
  L5_2.Scale = L6_2
  L5_2 = A0_2._container
  L6_2 = {}
  L7_2 = A0_2.bounds
  L7_2 = L7_2 * 2
  L7_2 = A1_2 - L7_2
  L8_2 = A0_2.scale
  L7_2 = L7_2 * L8_2
  L8_2 = A0_2.scale
  L8_2 = A2_2 * L8_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.ContentSize = L6_2
  L5_2 = A0_2._container
  L6_2 = {}
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.ViewSize = L6_2
  L5_2 = A0_2._container
  L5_2.VEnabled = false
  L5_2 = A0_2._container
  L6_2 = {}
  L7_2 = A0_2.bounds
  L7_2 = -L7_2
  L8_2 = A0_2.scale
  L7_2 = L7_2 * L8_2
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = A0_2._container
  L6_2 = {}
  L7_2 = A0_2.bounds
  L8_2 = A0_2.scale
  L7_2 = L7_2 * L8_2
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Bounds = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.set_pos
  L8_2 = A0_2
  L7_2 = A0_2.get_default_scroll_pos
  L7_2, L8_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2)
  A0_2.speed = nil
  L5_2 = A0_2._scroll_bar
  if L5_2 then
    L5_2 = A0_2._scroll_bar
    L6_2 = L5_2
    L5_2 = L5_2.init
    L5_2(L6_2)
  end
end

L2_1.init_scroll = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.max_width
  return L1_2
end

L2_1.get_background_width = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.max_height
  return L1_2
end

L2_1.get_background_height = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = application
  L1_2 = L1_2.size
  L1_2 = L1_2.height
  L2_2 = A0_2.max_height
  L1_2 = L1_2 / L2_2
  A0_2.scale = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.scale
  L1_2.Scale = L2_2
  L1_2 = application
  L1_2 = L1_2.size
  L1_2 = L1_2.width
  L2_2 = A0_2.scale
  L1_2 = L1_2 / L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = A0_2.scale
  L2_2 = L2_2 / L3_2
  L3_2 = A0_2._container
  L3_2 = L3_2.ViewPos
  L4_2 = A0_2._container
  L5_2 = {}
  L6_2 = A0_2.max_width
  L7_2 = A0_2.bounds
  L7_2 = L7_2 * 2
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.scale
  L6_2 = L6_2 * L7_2
  L7_2 = A0_2.max_height
  L8_2 = A0_2.scale
  L7_2 = L7_2 * L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.ContentSize = L5_2
  L4_2 = A0_2._container
  L5_2 = {}
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.ViewSize = L5_2
  L4_2 = A0_2._container
  L4_2.ViewPos = L3_2
  L4_2 = A0_2._container
  L5_2 = {}
  L6_2 = A0_2.bounds
  L6_2 = -L6_2
  L7_2 = A0_2.scale
  L6_2 = L6_2 * L7_2
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Translate = L5_2
  L4_2 = A0_2._container
  L5_2 = {}
  L6_2 = A0_2.bounds
  L7_2 = A0_2.scale
  L6_2 = L6_2 * L7_2
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Bounds = L5_2
  L4_2 = A0_2._scroll_bar
  if L4_2 then
    L4_2 = A0_2._scroll_bar
    L5_2 = L4_2
    L4_2 = L4_2.on_screen_resize
    L4_2(L5_2)
  end
end

L2_1.on_screen_resize = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2._container
  L2_2 = L2_2.ContentSize
  L2_2 = L2_2.w
  L3_2 = A0_2._container
  L3_2 = L3_2.ViewSize
  L3_2 = L3_2.w
  L2_2 = L2_2 - L3_2
  L2_2 = L2_2 / 2
  L1_2.x = L2_2
  L1_2.y = 0
  return L1_2
end

L2_1.get_default_scroll_pos = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.Vector2f
  L2_2 = A0_2._container
  L2_2 = L2_2.ViewPos
  L2_2 = L2_2.x
  L3_2 = A0_2.scale
  L2_2 = L2_2 / L3_2
  L3_2 = A0_2.bounds
  L2_2 = L2_2 + L3_2
  L3_2 = 0
  return L1_2(L2_2, L3_2)
end

L2_1.get_view_offset = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = A1_2.x
  L5_2 = A1_2.y
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.ViewPos = L3_2
  L2_2 = A0_2._scroll_bar
  if L2_2 then
    L2_2 = A0_2._scroll_bar
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
end

L2_1.set_pos = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2 = L1_2.ViewPos
  return L1_2
end

L2_1.get_pos = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.check_touch = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.check_move = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.check_up = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.check_hover = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.reset_hover = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.touch_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_scroll_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  A0_2._need_start_scroll = true
end

L2_1.on_mouse_down = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.on_mouse_move_inactive = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_move
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_scroll_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2._need_start_scroll
  if L2_2 then
    L2_2 = A0_2._container
    L3_2 = L2_2
    L2_2 = L2_2.ScrollBegin
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = GHL
    L2_2 = L2_2.SystemCursor
    if L2_2 then
      L2_2 = application
      L2_2 = L2_2.app
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      L3_2 = L3_2.SYSTEM_CURSOR_MOVE
      L2_2.Cursor = L3_2
    end
    A0_2._need_start_scroll = false
  end
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.ScrollMove
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar
  if L2_2 then
    L2_2 = A0_2._scroll_bar
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
end

L2_1.on_mouse_move = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._scroll_bar
  if L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.ContainerScroll
    L2_2 = L2_2[2]
    L2_2 = L2_2.Active
    if L2_2 then
      L2_2 = A0_2._container
      L2_2 = L2_2.Active
      if L2_2 then
        L2_2 = A0_2._scroll_bar
        L3_2 = L2_2
        L2_2 = L2_2.update
        L2_2(L3_2)
      end
    end
  end
end

L2_1.update = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.ScrollEnd
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._need_start_scroll = false
  L2_2 = GHL
  L2_2 = L2_2.SystemCursor
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = GHL
    L3_2 = L3_2.SystemCursor
    L3_2 = L3_2.SYSTEM_CURSOR_DEFAULT
    L2_2.Cursor = L3_2
  end
end

L2_1.on_mouse_up = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  A0_2._need_start_scroll = false
  L1_2 = GHL
  L1_2 = L1_2.SystemCursor
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = GHL
    L2_2 = L2_2.SystemCursor
    L2_2 = L2_2.SYSTEM_CURSOR_DEFAULT
    L1_2.Cursor = L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.reset_hover
  L1_2(L2_2)
end

L2_1.on_mouse_lost_focus = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_scroll_locked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2._scroll_bar
    if L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.ScrollBegin
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.x
  L4_2 = A0_2._wheel_scroll_speed
  L4_2 = A1_2 * L4_2
  L3_2 = L3_2 + L4_2
  L2_2.x = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.ScrollMove
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.ScrollEnd
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._scroll_bar
  L4_2 = L3_2
  L3_2 = L3_2.update
  L3_2(L4_2)
end

L2_1.on_mouse_wheel = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.disable_manual_scroll
  return L1_2
end

L2_1.is_scroll_locked = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.disable_touch
  return L1_2
end

L2_1.touch_locked = L3_1
return L2_1
