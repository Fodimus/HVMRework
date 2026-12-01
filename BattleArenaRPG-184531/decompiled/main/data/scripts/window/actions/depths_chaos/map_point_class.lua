local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = 8
L9_1 = L1_1.colors
L9_1 = L9_1.selection

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._def = A1_2
  L4_2 = assert
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A0_2.wnd = L4_2
  L4_2 = A0_2.wnd
  L4_2 = L4_2.images_prefix
  L5_2 = "general/"
  L4_2 = L4_2 .. L5_2
  A0_2.images_prefix = L4_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2 = L4_2(L5_2)
  A0_2.scene = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.create_root_container
  L4_2(L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2._art_container = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerShader
  L4_2 = L4_2()
  A0_2._disabled_container = L4_2
  L4_2 = A0_2._disabled_container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._art_container
  L4_2(L5_2, L6_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2._container_select = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._container_select
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._disabled_container
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._container_select
  L5_2 = L4_2
  L4_2 = L4_2.GetColorModificator
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1
  L4_2.Color = L5_2
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L8_1
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._outline_offset = L4_2
  L4_2 = A0_2._container_select
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._outline_offset
  L5_2 = L5_2 * -1
  L4_2.Translate = L5_2
end

L7_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.create_delay_container
  L1_2 = L1_2(L2_2)
  A0_2._container = L1_2
end

L7_1.create_root_container = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = {}
  L2_2.x = 70
  L2_2.y = 80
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

L7_1.create_delay_container = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  L1_2 = L1_2.order
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L7_1.get_order = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2.dump_info = A1_2
  A0_2._is_last = A2_2
  L3_2 = A0_2._is_last
  if L3_2 then
    L3_2 = "ui/actions/depths_chaos/map_point_big.layout"
    if L3_2 then
      goto lbl_10
    end
  end
  L3_2 = "ui/actions/depths_chaos/map_point.layout"
  ::lbl_10::
  A0_2.layout = L3_2
  L3_2 = A0_2._is_last
  if L3_2 then
    L3_2 = {}
    L4_2 = 60
    L5_2 = 104
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    if L3_2 then
      goto lbl_24
    end
  end
  L3_2 = {}
  L4_2 = 60
  L5_2 = 84
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  ::lbl_24::
  A0_2.root_size = L3_2
  L3_2 = A0_2._is_last
  if L3_2 then
    L3_2 = A0_2._def
    L3_2 = L3_2.position
    L4_2 = A0_2._def
    L4_2 = L4_2.position
    L4_2 = L4_2.y
    L4_2 = L4_2 - 10
    L3_2.y = L4_2
  end
end

L7_1.set_info = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.rendered_img
  if not L1_2 then
    L1_2 = {}
    A0_2.rendered_img = L1_2
  end
  L1_2 = Sandbox
  L1_2 = L1_2.mygui
  L1_2 = L1_2.RenderManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.renderLayout
  L3_2 = A0_2.root_size
  L4_2 = A0_2.layout
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = 9
  L3_2 = A0_2._is_last
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = A0_2.wnd
    L4_2 = L4_2._buildings_seed
    L5_2 = A0_2._def
    L5_2 = L5_2.id
    L5_2 = 100500 * L5_2
    L4_2 = L4_2 + L5_2
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = 8
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L4_2
  end
  A0_2.islands_idx = L2_2
  L3_2 = A0_2._def
  L3_2 = L3_2.is_fake
  L5_2 = A0_2
  L4_2 = A0_2.load_image
  L6_2 = "island_"
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "base"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.image = L4_2
  L6_2 = A0_2.rendered_img
  L6_2.base = true
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "avatar"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.state
  L7_2 = L7_2 == "completed"
  L8_2 = A0_2.state
  L8_2 = L8_2 == "completed"
  L9_2 = A0_2.wnd
  L9_2 = L9_2.last_completed_point
  if L9_2 == 0 then
    L7_2 = L3_2
  end
  if L7_2 then
    L6_2.visible = true
    L9_2 = L4_1.instance
    L10_2 = L9_2
    L9_2 = L9_2.get_me
    L9_2 = L9_2(L10_2)
    L10_2 = L6_1.fill_player_cell
    L11_2 = L6_2
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L6_2
    L11_2 = L6_2.findSkinWidget
    L13_2 = "_level"
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2.visible = false
    end
    L12_2 = A0_2.rendered_img
    if L10_2 then
      L13_2 = "_icon_sq"
      if L13_2 then
        goto lbl_93
      end
    end
    L13_2 = "_icon"
    ::lbl_93::
    L12_2.avatar = L13_2
  elseif L8_2 or L3_2 then
  else
    L10_2 = A0_2
    L9_2 = A0_2.load_image
    L11_2 = A0_2._def
    L11_2 = L11_2.bage
    L12_2 = "_"
    L13_2 = A0_2._def
    L13_2 = L13_2.quality
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L1_2
    L10_2 = L1_2.findWidget
    L12_2 = "type"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.image = L9_2
    L11_2 = A0_2.rendered_img
    L11_2.type = true
    if L6_2 then
      L6_2.visible = false
    end
  end
  A0_2.render_layout = L1_2
  L10_2 = A0_2
  L9_2 = A0_2.render
  L9_2(L10_2)
  L9_2 = L1_2.image
  L10_2 = L9_2.Texture
  L10_2.Filtered = true
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.arrow_down
  L12_2 = L10_2
  L11_2 = L10_2.Clone
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2._is_last
  if L12_2 then
    L12_2 = {}
    L13_2 = -1
    L14_2 = -1
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.Hotspot = L12_2
    L13_2 = L11_2
    L12_2 = L11_2.SetSize
    L14_2 = L1_2.width
    L14_2 = L14_2 * 0.9
    L15_2 = L1_2.height
    L12_2(L13_2, L14_2, L15_2)
  else
    L12_2 = {}
    L13_2 = -1
    L14_2 = -2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.Hotspot = L12_2
    L13_2 = L11_2
    L12_2 = L11_2.SetSize
    L14_2 = L1_2.width
    L14_2 = L14_2 * 0.9
    L15_2 = L1_2.height
    L15_2 = L15_2 * 0.9
    L12_2(L13_2, L14_2, L15_2)
  end
  L12_2 = L9_2
  L13_2 = L11_2
  return L12_2, L13_2
end

L7_1.construct_image = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.render_layout
  if not L1_2 then
    return
  end
  L1_2 = A0_2.render_layout
  L2_2 = L1_2
  L1_2 = L1_2.render
  L1_2(L2_2)
  L1_2 = A0_2.render_layout
  L1_2 = L1_2.image
  L2_2 = L1_2
  L1_2 = L1_2.SetSize
  L3_2 = A0_2.root_size
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.render_layout
  L1_2 = L1_2.image
  L2_2 = L1_2
  L1_2 = L1_2.SetTextureRect
  L3_2 = 0
  L4_2 = 0
  L5_2 = A0_2.root_size
  L5_2 = L5_2[1]
  L6_2 = A0_2.root_size
  L6_2 = L6_2[2]
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = A0_2.render_layout
  L1_2 = L1_2.image
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Hotspot = L2_2
end

L7_1.render = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.render_layout
  if not L2_2 then
    return
  end
  L2_2 = 0.1
  L4_2 = A1_2
  L3_2 = A1_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.render_layout
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "base"
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L2_3 = L0_3
      L1_3 = L0_3.isTypeOf
      L3_3 = "DelayedImageWidget"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = L0_1.pause
        L2_3 = L2_2
        L1_3(L2_3)
        while true do
          L1_3 = A0_2.render_layout
          if L1_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.render_is_ready
            L1_3 = L1_3(L2_3)
            if L1_3 then
              break
            end
          end
          L1_3 = L0_1.pause
          L2_3 = L2_2
          L1_3(L2_3)
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.render
          L1_3(L2_3)
        end
        L1_3 = coroutine
        L1_3 = L1_3.yield
        L1_3()
      end
    end
    A0_2.render_layout = nil
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.render
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L7_1.start_render = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.render_layout
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = pairs
  L2_2 = A0_2.rendered_img
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = nil
    L7_2 = type
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    if L7_2 == "string" then
      L7_2 = A0_2.render_layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.findSkinWidget
      L10_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2)
      L6_2 = L8_2
    else
      L7_2 = A0_2.render_layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.isTypeOf
      L9_2 = "DelayedImageWidget"
      L7_2 = L7_2(L8_2, L9_2)
      if not L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.isTypeOf
        L9_2 = "DelayedMaskImageWidget"
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          goto lbl_56
        end
      end
      L8_2 = L6_2
      L7_2 = L6_2.IsBusy
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = false
        return L7_2
      end
    end
    ::lbl_56::
  end
  L1_2 = true
  return L1_2
end

L7_1.render_is_ready = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = A0_2.images_prefix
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
  return L2_2
end

L7_1.load_image = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.play_skeleton_animation
  L3_2 = {}
  L4_2 = "/"
  L5_2 = A1_2
  L6_2 = ".nxa"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.skelet = L4_2
  L3_2.scale = 0.15
  L3_2.mix = 0
  L4_2 = A0_2._container
  L3_2.container = L4_2
  L4_2 = A0_2.wnd
  L4_2 = L4_2.thread
  L3_2.thread = L4_2
  L3_2.dnt_remove = true
  L4_2 = {}
  L5_2 = "Loop"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L3_2.shared = true
  L2_2 = L2_2(L3_2)
  return L2_2
end

L7_1.load_animation = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2._def
  L3_2 = L3_2.position
  L3_2 = L3_2.x
  L4_2 = A0_2._def
  L4_2 = L4_2.position
  L4_2 = L4_2.y
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
end

L7_1.update_position = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.state = "disabled"
  L1_2 = A0_2.wnd
  L1_2 = L1_2.team_is_ready
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.is_fake
    if L1_2 then
      A0_2.state = "completed"
    else
      L1_2 = A0_2.dump_info
      if not L1_2 then
        A0_2.state = "disabled"
      else
        L1_2 = A0_2.dump_info
        L1_2 = L1_2.is_completed
        if L1_2 then
          A0_2.state = "completed"
        else
          L1_2 = A0_2.dump_info
          L1_2 = L1_2.is_available
          if L1_2 then
            A0_2.state = "available"
          end
        end
      end
    end
  end
end

L7_1.update_state = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.update_position
  L1_2(L2_2)
  L1_2 = A0_2._container
  L3_2 = A0_2
  L2_2 = A0_2.get_order
  L2_2 = L2_2(L3_2)
  L1_2.Order = L2_2
  L1_2 = A0_2._container
  L2_2 = A0_2._def
  L2_2 = L2_2.scale
  if not L2_2 then
    L2_2 = 1
  end
  L1_2.Scale = L2_2
  L1_2 = A0_2._def
  L1_2 = L1_2.image
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.image
    if L1_2 ~= "" then
      L1_2 = Sandbox
      L1_2 = L1_2.ColorizedSprite
      L1_2 = L1_2()
      A0_2._sprite = L1_2
      L2_2 = A0_2
      L1_2 = A0_2.construct_image
      L1_2, L2_2 = L1_2(L2_2)
      A0_2._flag_image = L2_2
      A0_2._image = L1_2
      L1_2 = A0_2._sprite
      L2_2 = A0_2._image
      L1_2.Image = L2_2
      L2_2 = A0_2
      L1_2 = A0_2.add_img_object
      L1_2(L2_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_visual
  L1_2(L2_2)
  L1_2 = nx
  L1_2 = L1_2.DelayedContainer
  if L1_2 then
    L1_2 = A0_2.wnd
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3
      A0_2._delay_loaded = true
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

L7_1.load_visual = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._art_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._sprite
  L1_2(L2_2, L3_2)
end

L7_1.add_img_object = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "#ffffff"
  L2_2 = A0_2.wnd
  L2_2 = L2_2.last_completed_point
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.state
  if L3_2 == "completed" and 0 < L2_2 then
    L3_2 = A0_2._def
    L3_2 = L3_2.id
    if L3_2 ~= L2_2 then
      L1_2 = "#969696"
    end
  end
  L3_2 = A0_2._art_container
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L3_2.Color = L1_2
  L4_2 = A0_2.state
  if L4_2 == "disabled" then
    L4_2 = A0_2._disabled_container
    L5_2 = shaders
    L5_2 = L5_2.grayscaled_s
    L6_2 = L5_2
    L5_2 = L5_2.Clone
    L5_2 = L5_2(L6_2)
    L4_2.Shader = L5_2
  else
    L4_2 = A0_2._disabled_container
    L4_2.Shader = nil
  end
end

L7_1.update_visual = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._selected = A1_2
  if A1_2 then
    L2_2 = A0_2.wnd
    L3_2 = L2_2
    L2_2 = L2_2.check_point_selected
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.on_down
    L2_2(L3_2)
    L2_2 = A0_2._container
    L2_2.Order = 1000
    L2_2 = A0_2.wnd
    L3_2 = L2_2
    L2_2 = L2_2.on_point_selected
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.on_up
    L2_2(L3_2)
  end
end

L7_1.set_selected = L10_1
L10_1 = 0.2

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hover
  L1_2(L2_2)
end

L7_1.on_down = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear_hover
  L1_2(L2_2)
end

L7_1.on_up = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.start_selection
  L1_2(L2_2)
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 1
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L10_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.wnd
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = true
end

L7_1.set_hover = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._outline_showed
  if not L1_2 then
    return
  end
  L1_2 = A0_2._selected
  if L1_2 then
    return
  end
  L1_2 = A0_2._container_select
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.ControllerAlpha
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.Alpha
  L3_2.Begin = L5_2
  L3_2.End = 0
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Processor
  L5_2 = L5_2()
  L6_2 = L10_1
  L4_2.Time = L6_2
  L4_2.Controller = L2_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._container
    if L0_3 then
      L0_3 = A0_2._container
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_order
      L1_3 = L1_3(L2_3)
      L0_3.Order = L1_3
    end
  end
  
  L3_2.OnEnd = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = A0_2.wnd
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._outline_showed = false
end

L7_1.clear_hover = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    return
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  L2_2 = A0_2._image
  if not L2_2 then
    return
  end
  L3_2 = L2_2.Width
  L4_2 = L8_1
  L4_2 = L4_2 * 2
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.Height
  L5_2 = L8_1
  L5_2 = L5_2 * 2
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2._outline_offset
  L6_2 = A0_2._skeleton
  if L6_2 then
    L6_2 = L3_1.apply_skip_attribute
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.data
    L6_2(L7_2)
    L6_2 = A0_2._skeleton
    L7_2 = L6_2
    L6_2 = L6_2.calc_bounding_box
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.container
    L8_2 = L7_2
    L7_2 = L7_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = Sandbox
    L8_2 = L8_2.Vector2f
    L9_2 = L6_2.x
    L10_2 = L6_2.y
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L7_2
    L9_2 = L7_2.Transform
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L6_2.x
    L11_2 = L6_2.w
    L10_2 = L10_2 + L11_2
    L11_2 = L6_2.y
    L12_2 = L6_2.h
    L11_2 = L11_2 + L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L7_2
    L10_2 = L7_2.Transform
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L8_2.x
    L6_2.x = L10_2
    L10_2 = L8_2.y
    L6_2.y = L10_2
    L10_2 = L9_2.x
    L11_2 = L8_2.x
    L10_2 = L10_2 - L11_2
    L6_2.w = L10_2
    L10_2 = L9_2.y
    L11_2 = L8_2.y
    L10_2 = L10_2 - L11_2
    L6_2.h = L10_2
    L10_2 = L6_2.w
    if 0 < L10_2 then
      L10_2 = L6_2.h
      if 0 < L10_2 then
        L10_2 = L6_2.w
        L11_2 = L8_1
        L11_2 = L11_2 * 2
        L3_2 = L10_2 + L11_2
        L10_2 = L6_2.h
        L11_2 = L8_1
        L11_2 = L11_2 * 2
        L4_2 = L10_2 + L11_2
        L10_2 = L8_1
        L11_2 = L6_2.x
        L10_2 = L10_2 - L11_2
        L5_2.x = L10_2
        L10_2 = L8_1
        L11_2 = L6_2.y
        L10_2 = L10_2 - L11_2
        L5_2.y = L10_2
      end
    end
  end
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.CreateRenderTarget
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = 1
  L11_2 = true
  L12_2 = false
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.CreateRenderTarget
  L9_2 = L3_2
  L10_2 = L4_2
  L11_2 = 1
  L12_2 = true
  L13_2 = false
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L6_2 or not L7_2 then
    return
  end
  L8_2 = L6_2.Texture
  L8_2.Filtered = true
  L8_2 = L7_2.Texture
  L8_2.Filtered = true
  L8_2 = Sandbox
  L8_2 = L8_2.Image
  L9_2 = L6_2.Texture
  L10_2 = 0
  L11_2 = 0
  L12_2 = L3_2
  L13_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Image
  L10_2 = L7_2.Texture
  L11_2 = 0
  L12_2 = 0
  L13_2 = L3_2
  L14_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = 1.2
  L11_2 = math
  L11_2 = L11_2.floor
  L12_2 = L8_1
  L12_2 = L12_2 / L10_2
  L11_2 = L11_2(L12_2)
  L11_2 = L11_2 - 2
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = 0
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2._skeleton
  if L13_2 then
    L13_2 = application
    L13_2 = L13_2.app
    L14_2 = L13_2
    L13_2 = L13_2.build_object_outline
    L15_2 = L6_2
    L16_2 = A0_2._skeleton
    L16_2 = L16_2.container
    L17_2 = L5_2
    L18_2 = L10_2
    L19_2 = true
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  else
    L12_2 = L2_2.Hotspot
    L13_2 = Sandbox
    L13_2 = L13_2.Vector2f
    L14_2 = 0
    L15_2 = 0
    L13_2 = L13_2(L14_2, L15_2)
    L2_2.Hotspot = L13_2
    L13_2 = application
    L13_2 = L13_2.app
    L14_2 = L13_2
    L13_2 = L13_2.build_outline
    L15_2 = L6_2
    L16_2 = L2_2
    L17_2 = L8_1
    L18_2 = L10_2
    L19_2 = true
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L2_2.Hotspot = L12_2
    L13_2 = L8_1
    L14_2 = L12_2.x
    L15_2 = L2_2.Width
    L14_2 = L14_2 * L15_2
    L15_2 = L2_2.TextureW
    L14_2 = L14_2 / L15_2
    L13_2 = L13_2 + L14_2
    L5_2.x = L13_2
    L13_2 = L8_1
    L14_2 = L12_2.y
    L15_2 = L2_2.Height
    L14_2 = L14_2 * L15_2
    L15_2 = L2_2.TextureH
    L14_2 = L14_2 / L15_2
    L13_2 = L13_2 + L14_2
    L5_2.y = L13_2
  end
  L13_2 = application
  L13_2 = L13_2.app
  L14_2 = L13_2
  L13_2 = L13_2.build_outline
  L15_2 = L7_2
  L16_2 = L8_2
  L17_2 = 0
  L18_2 = L10_2
  L19_2 = true
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2 = application
  L13_2 = L13_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  
  function L15_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = 1
    L1_3 = L11_2
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3()
      L4_3 = application
      L4_3 = L4_3.app
      L5_3 = L4_3
      L4_3 = L4_3.build_outline
      L6_3 = L6_2
      L7_3 = L9_2
      L8_3 = 0
      L9_3 = L10_2
      L10_3 = false
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      L4_3 = L7_2
      L5_3 = L6_2
      L7_2 = L5_3
      L6_2 = L4_3
      L4_3 = L9_2
      L5_3 = L8_2
      L9_2 = L5_3
      L8_2 = L4_3
    end
    L0_3 = L6_2
    L1_3 = L0_3
    L0_3 = L0_3.Discard
    L0_3(L1_3)
    L0_3 = L7_2
    L1_3 = L0_3
    L0_3 = L0_3.Discard
    L0_3(L1_3)
  end
  
  L13_2(L14_2, L15_2)
  L13_2 = A0_2._container_select
  L14_2 = L13_2
  L13_2 = L13_2.AddObject
  L15_2 = L0_1.new
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.Sprite
  L17_2 = L17_2()
  L16_2.Image = L9_2
  L16_2[1] = L17_2
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2)
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  A0_2._outline = L9_2
  A0_2._outline_offset = L5_2
  L13_2 = A0_2._container_select
  L14_2 = L5_2 * -1
  L13_2.Translate = L14_2
end

L7_1.build_outline = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._outline
  if L1_2 then
    L1_2 = A0_2._outline
    L1_2.Texture = nil
    A0_2._outline = nil
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._skeleton = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._image
  if L1_2 then
    L1_2 = A0_2._image
    L1_2.Texture = nil
    A0_2._image = nil
  end
  L1_2 = A0_2._container_select
  if L1_2 then
    L1_2 = A0_2._container_select
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._container_select = nil
  end
  A0_2._outline_showed = nil
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = A0_2._container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._container = nil
  end
end

L7_1.discard = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  while true do
    L1_2 = A0_2.wnd
    L2_2 = L1_2
    L1_2 = L1_2.resources_loaded
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L7_1.check_delay_load = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.on_loaded_complete = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    return
  end
  L1_2 = A0_2._outline
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.build_outline
    L1_2(L2_2)
  end
end

L7_1.start_selection = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._delay_loaded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_delay_rect
    return L1_2(L2_2)
  else
    L1_2 = A0_2._image
    if not L1_2 then
      L1_2 = A0_2._mask
    end
    if L1_2 then
      L2_2 = {}
      L3_2 = A0_2._def
      L3_2 = L3_2.position
      L3_2 = L3_2.x
      L2_2.x = L3_2
      L3_2 = A0_2._def
      L3_2 = L3_2.position
      L3_2 = L3_2.y
      L2_2.y = L3_2
      L3_2 = L1_2.Width
      L2_2.width = L3_2
      L3_2 = L1_2.Height
      L2_2.height = L3_2
      return L2_2
    end
    L2_2 = A0_2._skeleton
    if L2_2 then
      L2_2 = A0_2._skeleton
      L3_2 = L2_2
      L2_2 = L2_2.calc_bounding_box
      L2_2 = L2_2(L3_2)
      L3_2 = {}
      L4_2 = L2_2.x
      L5_2 = A0_2._def
      L5_2 = L5_2.position
      L5_2 = L5_2.x
      L4_2 = L4_2 + L5_2
      L3_2.x = L4_2
      L4_2 = L2_2.y
      L5_2 = A0_2._def
      L5_2 = L5_2.position
      L5_2 = L5_2.y
      L4_2 = L4_2 + L5_2
      L3_2.y = L4_2
      L4_2 = L2_2.w
      L3_2.width = L4_2
      L4_2 = L2_2.h
      L3_2.height = L4_2
      return L3_2
    end
  end
end

L7_1.get_rect = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._container
  L2_2 = L2_2.Visible
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._delay_loaded
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_delay_touch
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.check_normal_touch
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
end

L7_1.check_touch = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.scene
  L2_2 = L2_2.absolutePosition
  L2_2 = L2_2.left
  L3_2 = A0_2.scene
  L3_2 = L3_2.absolutePosition
  L3_2 = L3_2.top
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = A1_2.x
  L5_2 = L5_2 - L2_2
  L6_2 = A1_2.y
  L6_2 = L6_2 - L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_delay_rect
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._container
  L7_2 = L6_2
  L6_2 = L6_2.GlobalToLocal
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.x
  L8_2 = L5_2.x
  if not (L7_2 < L8_2) then
    L7_2 = L6_2.x
    L8_2 = L5_2.x
    L9_2 = L5_2.width
    L8_2 = L8_2 + L9_2
    if not (L7_2 > L8_2) then
      L7_2 = L6_2.y
      L8_2 = L5_2.y
      if not (L7_2 < L8_2) then
        L7_2 = L6_2.y
        L8_2 = L5_2.y
        L9_2 = L5_2.height
        L8_2 = L8_2 + L9_2
        if not (L7_2 > L8_2) then
          goto lbl_43
        end
      end
    end
  end
  L7_2 = false
  do return L7_2 end
  goto lbl_45
  ::lbl_43::
  L7_2 = true
  do return L7_2 end
  ::lbl_45::
  L7_2 = false
  return L7_2
end

L7_1.check_delay_touch = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._image
  if not L2_2 then
    L2_2 = A0_2._mask
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A0_2.scene
  L2_2 = L2_2.absolutePosition
  L2_2 = L2_2.left
  L3_2 = A0_2.scene
  L3_2 = L3_2.absolutePosition
  L3_2 = L3_2.top
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = A1_2.x
  L5_2 = L5_2 - L2_2
  L6_2 = A1_2.y
  L6_2 = L6_2 - L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GlobalToLocal
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = false
  L7_2 = A0_2._mask
  if L7_2 then
    L7_2 = A0_2._mask
    L8_2 = L7_2
    L7_2 = L7_2.CheckBit
    L9_2 = L5_2.x
    L10_2 = L5_2.y
    L11_2 = application
    L11_2 = L11_2.resources
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L6_2 = L7_2
  else
    L7_2 = A0_2._skeleton
    if L7_2 then
      L7_2 = A0_2._image
      if L7_2 then
        L7_2 = A0_2._skeleton
        L7_2 = L7_2.container
        L8_2 = L7_2
        L7_2 = L7_2.GlobalToLocal
        L9_2 = L4_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A0_2._skeleton
        L8_2 = L8_2.object
        L9_2 = L8_2
        L8_2 = L8_2.CheckSlotHit
        L10_2 = "main"
        L11_2 = L7_2
        L12_2 = application
        L12_2 = L12_2.resources
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        L6_2 = L8_2
    end
    else
      L7_2 = A0_2._image
      if L7_2 then
        L7_2 = A0_2._flag_image
        if L7_2 then
          L7_2 = A0_2._image
          L8_2 = L7_2
          L7_2 = L7_2.CheckBit
          L9_2 = L5_2.x
          L10_2 = L5_2.y
          L11_2 = application
          L11_2 = L11_2.resources
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
          L8_2 = A0_2._flag_image
          L9_2 = L8_2
          L8_2 = L8_2.CheckBit
          L10_2 = L5_2.x
          L11_2 = L5_2.y
          L12_2 = application
          L12_2 = L12_2.resources
          L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
          L6_2 = L8_2
        end
      end
    end
  end
  return L6_2
end

L7_1.check_normal_touch = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2._def
  L3_2 = L3_2.scale
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A0_2.scene
  L4_2 = L4_2.absolutePosition
  L4_2 = L4_2.left
  L5_2 = A0_2.scene
  L5_2 = L5_2.absolutePosition
  L5_2 = L5_2.top
  L6_2 = A0_2._delay_loaded
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_rect
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2.width
    L2_2 = L6_2.height
    L1_2 = L7_2
  else
    L6_2 = A0_2._image
    if not L6_2 then
      L6_2 = A0_2._mask
    end
    L6_2 = L6_2.Width
    L7_2 = A0_2._image
    if not L7_2 then
      L7_2 = A0_2._mask
    end
    L2_2 = L7_2.Height
    L1_2 = L6_2
  end
  L6_2 = {}
  L7_2 = A0_2._def
  L7_2 = L7_2.position
  L7_2 = L7_2.x
  L7_2 = L7_2 + L4_2
  L6_2.left = L7_2
  L7_2 = A0_2._def
  L7_2 = L7_2.position
  L7_2 = L7_2.y
  L7_2 = L7_2 + L5_2
  L6_2.top = L7_2
  L7_2 = L1_2 * L3_2
  L6_2.width = L7_2
  L7_2 = L2_2 * L3_2
  L6_2.height = L7_2
  return L6_2
end

L7_1.get_gui_data = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.x = 0
  L1_2.y = 0
  L1_2.width = 140
  L1_2.height = 157
  return L1_2
end

L7_1.get_delay_rect = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.dump_info
  if L1_2 then
    L2_2 = A0_2._def
    L2_2 = L2_2.is_fake
    if not L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.depths_chaos_squad
  L4_2 = L3_2
  L3_2 = L3_2.get_squad
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_point_popup
    L6_2 = TRSTR
    L6_2 = L6_2["hero_event.need_team"]
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = L1_2.def
  L4_2 = L4_2.line
  L5_2 = A0_2.wnd
  L5_2 = L5_2.ready_line
  if L4_2 > L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_point_popup
    L6_2 = TRSTR
    L6_2 = L6_2["depths_chaos.lock_point_popup_text"]
    L4_2(L5_2, L6_2)
    return
  else
    L4_2 = L1_2.is_completed
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_point_popup
      L6_2 = TRSTR
      L6_2 = L6_2["he_point.popup.state_complete"]
      L7_2 = {}
      L7_2.hide_button = true
      L4_2(L5_2, L6_2, L7_2)
      return
    end
  end
  L4_2 = L1_2.is_available
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.set_selected
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.wnd
    L5_2 = L4_2
    L4_2 = L4_2.on_room_click
    L6_2 = L1_2.id
    L4_2(L5_2, L6_2)
  end
end

L7_1.on_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_gui_data
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.wnd
  L5_2 = L4_2
  L4_2 = L4_2.show_point_popup
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L7_1.show_point_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L1_2.Alpha = 0
end

L7_1.force_hide = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2._def
  L4_2 = L4_2.line
  L4_2 = L4_2 - 1
  L4_2 = A3_2 * L4_2
  if L4_2 < 0 then
    L4_2 = 0
  end
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.GetColorModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = 1
  if 0 < L4_2 then
    L8_2 = {}
    L9_2 = {}
    L10_2 = Sandbox
    L10_2 = L10_2.ControllerAlpha
    L11_2 = L5_2
    L10_2 = L10_2(L11_2)
    L9_2.Begin = 1
    L9_2.End = 1
    L9_2[1] = L10_2
    L8_2.time = L4_2
    L8_2[1] = L9_2
    L6_2[L7_2] = L8_2
    L7_2 = L7_2 + 1
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerAlpha
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L9_2.Begin = 1
  L9_2.End = 0
  L9_2[1] = L10_2
  L8_2.time = A2_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.discard
    L0_3(L1_3)
  end
  
  L8_2.on_end = L10_2
  L8_2[1] = L9_2
  L6_2[L7_2] = L8_2
  L8_2 = L3_1.build_sequency
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L10_2 = A1_2
  L9_2 = A1_2.AddThread
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.Start
  L9_2(L10_2)
  L9_2 = A2_2 + L4_2
  return L9_2
end

L7_1.do_hide = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.build_sequency
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2.time = A2_2
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.AddThread
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
end

L7_1.do_show = L11_1
return L7_1
