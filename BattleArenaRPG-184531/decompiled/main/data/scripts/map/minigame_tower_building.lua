local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "map.islands_building"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_tower_data
  L3_2(L4_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.get_show_lock = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.build_outline
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.build_outline = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._image
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.load_image
    L3_2 = "minigame_tower_mask"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2._image
    L2_2 = L2_2.Width
    L3_2 = A0_2._image
    L3_2 = L3_2.Height
    L5_2 = L1_2
    L4_2 = L1_2.SetSize
    L6_2 = L2_2 * 1.5
    L7_2 = L3_2 * 1.5
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.map
    L5_2 = L4_2
    L4_2 = L4_2.create_mask_sprite
    L6_2 = L1_2
    L7_2 = {}
    L8_2 = A0_2._def
    L8_2 = L8_2.position
    L8_2 = L8_2.x
    L9_2 = 0.25 * L2_2
    L8_2 = L8_2 - L9_2
    L9_2 = A0_2._def
    L9_2 = L9_2.position
    L9_2 = L9_2.y
    L10_2 = 0.25 * L3_2
    L9_2 = L9_2 - L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    return L4_2(L5_2, L6_2, L7_2)
  end
end

L4_1.create_mask = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._disabled_container
  if L1_2 then
    return
  end
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = Sandbox
  L3_2 = L3_2.ColorizedSprite
  L3_2 = L3_2()
  L5_2 = A0_2
  L4_2 = A0_2.load_image
  L6_2 = A0_2._def
  L6_2 = L6_2.image
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.Image = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2._disabled_container = L2_2
  L2_2 = A0_2._disabled_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._disabled_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._disabled_container
  L3_2 = shaders
  L3_2 = L3_2.grayscaled_s
  L4_2 = L3_2
  L3_2 = L3_2.Clone
  L3_2 = L3_2(L4_2)
  L2_2.Shader = L3_2
end

L4_1.create_disabled_tower = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.minigame_towers
  L2_2 = L1_2
  L1_2 = L1_2.get_tower_data
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._tower_data = L1_2
end

L4_1.update_tower_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._tower_data
  L2_2 = L2_2.stage
  L3_2 = "/"
  L4_2 = A0_2._tower_data
  L4_2 = L4_2.total_stages
  L2_2 = L2_2 .. L3_2 .. L4_2
  return L2_2
end

L4_1.get_name = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._label
  L2_2 = L1_2
  L1_2 = L1_2.GetColorModificator
  L1_2 = L1_2(L2_2)
  L1_2.Alpha = 0
  L2_2 = A0_2
  L1_2 = A0_2.create_disabled_tower
  L1_2(L2_2)
end

L4_1.set_disabled = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._container
  L2_2.Visible = A1_2
  L2_2 = A0_2._top_container
  L2_2.Visible = A1_2
end

L4_1.set_visible = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.lbl_bg
  if L1_2 then
    L1_2 = A0_2.lbl_bg
    L2_2 = {}
    L3_2 = 34
    L4_2 = A0_2.lbl_bg
    L4_2 = L4_2.Size
    L4_2 = L4_2.h
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L1_2.Size = L2_2
    L1_2 = A0_2.lbl_bg
    L2_2 = {}
    L3_2 = A0_2.lbl_bg
    L3_2 = L3_2.Size
    L3_2 = L3_2.w
    L3_2 = -L3_2
    L3_2 = L3_2 * 0.5
    L4_2 = A0_2.lbl_bg
    L4_2 = L4_2.Pos
    L4_2 = L4_2.y
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L1_2.Pos = L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_visible
  L3_2 = A0_2._tower_data
  L3_2 = L3_2.completed
  L3_2 = not L3_2
  L1_2(L2_2, L3_2)
end

L4_1.load_visual = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._sprite
  if L2_2 then
    L2_2 = A0_2._sprite
    L2_2.Visible = A1_2
  end
  L2_2 = A0_2._container_select
  L2_2.Visible = A1_2
end

L4_1.set_object_image_visible = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_unlocked
  if L1_2 then
    L1_2 = A0_2._enough_stars
  end
  return L1_2
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.lock_container
  if not L1_2 then
    return
  end
  L1_2 = A0_2._tower_data
  L1_2 = L1_2.def
  L1_2 = L1_2.chapter_id
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.check_chapter_unlock
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  A0_2.cause = L3_2
  A0_2._is_unlocked = L2_2
  L2_2 = A0_2._is_unlocked
  if L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.available
    L3_2 = L2_2
    L2_2 = L2_2.get_user_campaign_stars
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._tower_data
    L3_2 = L3_2.need_stars
    L3_2 = L2_2 >= L3_2
    A0_2._enough_stars = L3_2
  else
    A0_2._enough_stars = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_tower_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_visual_state
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_line_complete
    L4_2 = "enable_minigame_tower"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      goto lbl_51
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_disabled
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_object_image_visible
  L4_2 = false
  L2_2(L3_2, L4_2)
  goto lbl_53
  ::lbl_51::
  L3_2 = A0_2
  L2_2 = A0_2.start_enable_animation
  L2_2(L3_2)
  ::lbl_53::
end

L4_1.update_visual = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._disabled_container
  if L1_2 then
    L1_2 = L1_1.instance
    L1_2 = L1_2.tutorial
    L2_2 = L1_2
    L1_2 = L1_2.is_active
    L1_2 = L1_2(L2_2)
    if L1_2 then
      return
    end
  end
  L1_2 = A0_2._tower_data
  L1_2 = L1_2.def
  L1_2 = L1_2.chapter_id
  L2_2 = A0_2._is_unlocked
  if not L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.show_locked_minigame_tower
    L4_2 = {}
    L4_2.chapter_id = L1_2
    L2_2(L3_2, L4_2)
    return
  else
    L2_2 = A0_2._enough_stars
    if not L2_2 then
      L2_2 = L1_1.instance
      L2_2 = L2_2.available
      L3_2 = L2_2
      L2_2 = L2_2.get_user_campaign_stars
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2._tower_data
      L3_2 = L3_2.need_stars
      L3_2 = L3_2 - L2_2
      if L1_2 == 1 then
        L3_2 = nil
      end
      L4_2 = A0_2.map
      L5_2 = L4_2
      L4_2 = L4_2.show_locked_minigame_tower
      L6_2 = {}
      L6_2.stars = L3_2
      L4_2(L5_2, L6_2)
      return
    else
      L2_2 = A0_2._tower_data
      L2_2 = L2_2.completed
      if L2_2 then
        return
      end
    end
  end
  L2_2 = L2_1.current_scene
  L2_2 = L2_2.name
  if L2_2 ~= "MinigameTowerScene" then
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "MinigameTowerScene"
    L5_2 = {}
    L6_2 = A0_2._tower_data
    L6_2 = L6_2.def
    L6_2 = L6_2.id
    L5_2.tower_id = L6_2
    L6_2 = A0_2._tower_data
    L6_2 = L6_2.stage
    L5_2.stage = L6_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = true
  return L2_2
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._disabled_container
  if L1_2 then
    L1_2 = A0_2._disabled_container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._disabled_container = nil
  end
end

L4_1.clear_disabled_container = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.clear_disabled_container
  L1_2(L2_2)
end

L4_1.discard = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._disabled_container
  if not L1_2 then
    return
  end
  L1_2 = A0_2._disabled_container
  A0_2._disabled_container = nil
  L3_2 = A0_2
  L2_2 = A0_2.set_object_image_visible
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L8_2 = L1_2
  L7_2 = L1_2.GetColorModificator
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Begin = 1
  L5_2.End = 0
  L5_2[1] = L6_2
  L4_2.time = 0.6
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.Clear
    L0_3(L1_3)
  end
  
  L4_2.on_end = L6_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2.map
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L4_1.start_enable_animation = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.play_skeleton_animation
  L2_2 = {}
  L2_2.skelet = "/images/animations/minigame_tower_appear.nxa"
  L2_2.scale = 1
  L3_2 = A0_2._container
  L2_2.container = L3_2
  L3_2 = A0_2.map
  L3_2 = L3_2.thread
  L2_2.thread = L3_2
  L3_2 = {}
  L2_2.play = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Start"
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L1_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = 40
  L5_2 = 138
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Translate = L3_2
end

L4_1.start_appear_spine_animation = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._tower_data
  L1_2 = L1_2.completed
  L1_2 = not L1_2
  L3_2 = A0_2
  L2_2 = A0_2.set_visible
  L4_2 = true
  L2_2(L3_2, L4_2)
  if L1_2 then
    L2_2 = 0
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = 1
  ::lbl_13::
  if L1_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = 0
  ::lbl_19::
  L4_2 = {}
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerSpriteAlpha
  L9_2 = A0_2._sprite
  L8_2 = L8_2(L9_2)
  L7_2.Begin = L2_2
  L7_2.End = L3_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = A0_2._top_container
  L10_2 = L9_2
  L9_2 = L9_2.GetColorModificator
  L9_2, L10_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.Begin = L2_2
  L7_2.End = L3_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._disabled_container
  if L5_2 then
    L5_2 = A0_2._disabled_container
    L6_2 = L5_2
    L5_2 = L5_2.GetColorModificator
    L5_2 = L5_2(L6_2)
    L5_2.Alpha = L2_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L4_2
    L8_2 = {}
    L9_2 = Sandbox
    L9_2 = L9_2.ControllerAlpha
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L8_2.Begin = L2_2
    L8_2.End = L3_2
    L8_2[1] = L9_2
    L6_2(L7_2, L8_2)
  end
  if L1_2 then
    L6_2 = A0_2
    L5_2 = A0_2.start_appear_spine_animation
    L5_2(L6_2)
    L5_2 = ui_event_sound
    L6_2 = "snd_positive_aura_3"
    L5_2(L6_2)
  end
  L5_2 = L3_1.build_sequency
  L6_2 = {}
  L7_2 = {}
  L8_2 = L4_2
  L7_2.time = 0.6
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.set_visible
    L2_3 = L1_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2.on_end = L9_2
  L7_2[1] = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.Start
  L6_2(L7_2)
  L6_2 = A0_2.map
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L4_1.appear_animation = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L4_1.get_order = L5_1
return L4_1
