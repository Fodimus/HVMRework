local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_delay_container
  L1_2 = L1_2(L2_2)
  A0_2._delay_container = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._delay_container
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_delayed_container_params
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L2_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = L2_2.x
  L7_2 = L2_2.y
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L4_2.scale = L1_2
  return L3_2(L4_2)
end

L4_1.create_delay_container = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2._def
  L2_2 = L2_2.delay_position
  if not L2_2 then
    L2_2 = {}
    L2_2.x = 200
    L2_2.y = 220
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_delayed_container_params = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = nx
  L1_2 = L1_2.DelayedContainer
  if L1_2 then
    A0_2._outline_loading = true
    L1_2 = A0_2.map
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3
      A0_2._delay_loaded = true
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.check_delay_load
      L0_3(L1_3)
      A0_2._delay_loaded = nil
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_loaded_complete
      L0_3(L1_3)
    end
    
    L1_2(L2_2, L3_2)
  end
end

L4_1.load_visual = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  while true do
    L1_2 = A0_2._delay_container
    L2_2 = L1_2
    L1_2 = L1_2.IsBusy
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
  L1_2 = ipairs
  L2_2 = A0_2._delayed_images
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    while true do
      L7_2 = L5_2
      L6_2 = L5_2.IsBusy
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        break
      end
      L6_2 = coroutine
      L6_2 = L6_2.yield
      L6_2()
    end
  end
end

L4_1.check_delay_load = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._delay_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._sprite
  L1_2(L2_2, L3_2)
end

L4_1.add_img_object = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.play_skeleton_animation
  L4_2 = {}
  L5_2 = "/"
  L6_2 = A0_2.map
  L6_2 = L6_2.images_prefix
  L7_2 = A1_2
  L8_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.skelet = L5_2
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L4_2.scale = L5_2
  L4_2.mix = 0
  L5_2 = A0_2._delay_container
  L4_2.container = L5_2
  L5_2 = A0_2.map
  L5_2 = L5_2.thread
  L4_2.thread = L5_2
  L4_2.dnt_remove = true
  L6_2 = A0_2
  L5_2 = A0_2.get_start_animations
  L5_2 = L5_2(L6_2)
  L4_2.play = L5_2
  L4_2.shared = true
  L3_2 = L3_2(L4_2)
  return L3_2
end

L4_1.load_animation = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.data
    if L1_2 then
      L1_2 = A0_2._image
      if not L1_2 then
        L1_2 = A0_2._skeleton
        L1_2 = L1_2.data
        L2_2 = L1_2
        L1_2 = L1_2.GetSlotImage
        L3_2 = "main"
        L1_2 = L1_2(L2_2, L3_2)
        A0_2._image = L1_2
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_crop_rect
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2._delayed_images
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = MyGUI
    L6_2 = L6_2.Gui
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.destroyWidget
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  A0_2._delayed_image = nil
  A0_2._outline_loading = nil
end

L4_1.on_loaded_complete = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = A0_2.map
  L4_2 = L4_2.images_prefix
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  L3_2 = A0_2._delayed_images
  if not L3_2 then
    L3_2 = {}
    A0_2._delayed_images = L3_2
  end
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/image_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.map
  L7_2 = L7_2.delegate
  L7_2 = L7_2.gui
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L3_2.image = L2_2
  L3_2.visible = false
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2._delayed_images
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L2_2
end

L4_1.load_image = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    return
  end
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.start_selection
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.start_selection = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_delay_rect
    return L1_2(L2_2)
  else
    L1_2 = L4_1.baseclass
    L1_2 = L1_2.get_rect
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L4_1.get_rect = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._container
  L2_2 = L2_2.Visible
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._delay_loaded
  if L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.Vector2f
    L3_2 = A1_2.x
    L4_2 = A1_2.y
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2._label
    if L3_2 then
      L3_2 = A0_2._label
      L4_2 = L3_2
      L3_2 = L3_2.GlobalToLocal
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2.lbl_bg
      L4_2 = L4_2.Pos
      L5_2 = A0_2.lbl_bg
      L5_2 = L5_2.Size
      L6_2 = L3_2.x
      L7_2 = L4_2.x
      if L6_2 >= L7_2 then
        L6_2 = L3_2.y
        L7_2 = L4_2.y
        if L6_2 >= L7_2 then
          L6_2 = L3_2.x
          L7_2 = L4_2.x
          L8_2 = L5_2.w
          L7_2 = L7_2 + L8_2
          if L6_2 < L7_2 then
            L6_2 = L3_2.y
            L7_2 = L4_2.y
            L8_2 = L5_2.h
            L7_2 = L7_2 + L8_2
            if L6_2 < L7_2 then
              L6_2 = true
              return L6_2
            end
          end
        end
      end
      L6_2 = A0_2.lbl_sub_labels
      if L6_2 then
        L6_2 = A0_2.lbl_sub_labels
        L6_2 = L6_2.bg
        L6_2 = L6_2.Pos
        L7_2 = A0_2.lbl_sub_labels
        L7_2 = L7_2.bg
        L7_2 = L7_2.Size
        L8_2 = L3_2.x
        L9_2 = L6_2.x
        if L8_2 >= L9_2 then
          L8_2 = L3_2.y
          L9_2 = L6_2.y
          if L8_2 >= L9_2 then
            L8_2 = L3_2.x
            L9_2 = L6_2.x
            L10_2 = L7_2.w
            L9_2 = L9_2 + L10_2
            if L8_2 < L9_2 then
              L8_2 = L3_2.y
              L9_2 = L6_2.y
              L10_2 = L7_2.h
              L9_2 = L9_2 + L10_2
              if L8_2 < L9_2 then
                L8_2 = true
                return L8_2
              end
            end
          end
        end
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.get_delay_rect
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._container
    L5_2 = L4_2
    L4_2 = L4_2.GlobalToLocal
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.x
    L6_2 = L3_2.x
    if not (L5_2 < L6_2) then
      L5_2 = L4_2.x
      L6_2 = L3_2.x
      L7_2 = L3_2.width
      L6_2 = L6_2 + L7_2
      if not (L5_2 > L6_2) then
        L5_2 = L4_2.y
        L6_2 = L3_2.y
        if not (L5_2 < L6_2) then
          L5_2 = L4_2.y
          L6_2 = L3_2.y
          L7_2 = L3_2.height
          L6_2 = L6_2 + L7_2
          if not (L5_2 > L6_2) then
            goto lbl_108
          end
        end
      end
    end
    L5_2 = false
    do return L5_2 end
    goto lbl_110
    ::lbl_108::
    L5_2 = true
    return L5_2
  end
  ::lbl_110::
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.check_touch
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.check_touch = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_rect
    L1_2 = L1_2(L2_2)
    L2_2 = {}
    L3_2 = A0_2._def
    L3_2 = L3_2.position
    L3_2 = L3_2.x
    L4_2 = L1_2.width
    L3_2 = L3_2 + L4_2
    L2_2.x = L3_2
    L3_2 = A0_2._def
    L3_2 = L3_2.position
    L3_2 = L3_2.y
    L4_2 = L1_2.height
    L3_2 = L3_2 + L4_2
    L2_2.y = L3_2
    return L2_2
  else
    L1_2 = L4_1.baseclass
    L1_2 = L1_2.get_center
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L4_1.get_center = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delay_loaded
  if not L1_2 then
    L1_2 = A0_2._outline_loading
    if L1_2 then
    else
      L1_2 = L4_1.baseclass
      L1_2 = L1_2.build_outline
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end
end

L4_1.build_outline = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 0
  L3_2 = 500 * L1_2
  L2_2.width = L3_2
  L3_2 = 600 * L1_2
  L2_2.height = L3_2
  return L2_2
end

L4_1.get_delay_rect = L5_1
return L4_1
