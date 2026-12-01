local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.hero_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = "none"
L8_1 = "dead"
L9_1 = "can_cast"
L10_1 = "trigger"
L11_1 = "use"
L12_1 = "target"
L13_1 = {}
L13_1.disarm = "effects_common#animation_stun"
L13_1.silence = "effects_common#animation_stun"
L13_1.onlyatk = "effects_common#animation_stun"

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2._parent = A3_2
  A0_2._layout = A1_2
  A0_2._hero = A2_2
  L4_2 = L7_1
  A0_2._state = L4_2
  A0_2._last_tick = -1
  A0_2._destroyed = false
  L5_2 = A0_2
  L4_2 = A0_2.setup
  L4_2(L5_2)
end

L6_1._init = L14_1

function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = require
  L1_2 = "battle.resources_loader"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.preload_animation
  L2_2 = pairs
  L3_2 = L13_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L8_2 = L6_2
    L7_2(L8_2)
  end
  L2_2 = L1_2
  L3_2 = "/images/animations/hero_button_skill.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/hero_button.nxa"
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = "/images/animations/hero_icon.nxa"
  L2_2(L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Texture
  L2_2 = L2_2[3]
  L2_2 = L2_2.PreloadTexture
  if L2_2 then
    L2_2 = images
    L2_2 = L2_2.scenes
    L2_2 = L2_2.battle
    L2_2 = L2_2.avatar_highlight_gradient
    L2_2 = L2_2.Texture
    L3_2 = L2_2
    L2_2 = L2_2.Preload
    L2_2(L3_2)
  end
end

L6_1.preload_resources = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._hero
  return L1_2
end

L6_1.get_hero = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._layout
  return L1_2
end

L6_1.get_layout = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._hero
  if L1_2 then
    L1_2 = A0_2._hero
    L1_2 = L1_2.model
    L2_2 = L1_2
    L1_2 = L1_2.get_manual_skill_select_type
    L1_2 = L1_2(L2_2)
    L2_2 = L4_1.skill_target_select_type
    L2_2 = L2_2.none
    L1_2 = L1_2 ~= L2_2
  end
  return L1_2
end

L6_1.need_manual_target = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell"
  return L1_2(L2_2, L3_2)
end

L6_1.get_button = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.absoluteRect
  L2_2 = {}
  L3_2 = L1_2.left
  L4_2 = L1_2.right
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 * 0.5
  L4_2 = L1_2.top
  L5_2 = L1_2.bottom
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L6_1.get_button_pos = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._hero
  L1_2 = L1_2.model
  if not L1_2 then
    L1_2 = 0
    return L1_2
  end
  L1_2 = A0_2._hero
  L1_2 = L1_2.model
  L1_2 = L1_2.battle
  if not L1_2 then
    L1_2 = 0
    return L1_2
  end
  L1_2 = A0_2._hero
  L1_2 = L1_2.model
  L1_2 = L1_2.battle
  L1_2 = L1_2.tick
  return L1_2
end

L6_1.get_tick = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._destroyed
  return L1_2
end

L6_1.is_destroyed = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._layout
  L1_2 = L1_2.parent
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.getUserString
    L4_2 = "Mirror"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2 == "true"
  end
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_special_icons_names
  L6_2 = A0_2._hero
  L6_2 = L6_2.model
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  A0_2._hurt_icon_name = L5_2
  A0_2._ult_icon_name = L4_2
  L4_2 = L1_1.fill_layout
  L5_2 = L3_2
  L6_2 = A0_2._hero
  L6_2 = L6_2.model
  L7_2 = {}
  L7_2.mirror = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2._ult_icon_name
  if L4_2 then
    L4_2 = A0_2._hurt_icon_name
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.findWidget
      L6_2 = "hero_icon"
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.findSkinWidget
        L6_2 = "hero_icon"
        L4_2 = L4_2(L5_2, L6_2)
      end
      A0_2._avatar_icon_w = L4_2
      L4_2 = A0_2._avatar_icon_w
      if L4_2 then
        L4_2 = {}
        L5_2 = A0_2._avatar_icon_w
        L5_2 = L5_2.image
        L4_2.normal = L5_2
        L5_2 = L1_1.get_avatar_image
        L6_2 = A0_2._ult_icon_name
        L7_2 = L2_2
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.ult = L5_2
        L5_2 = L1_1.get_avatar_image
        L6_2 = A0_2._hurt_icon_name
        L7_2 = L2_2
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.hurt = L5_2
        A0_2._avatar_icon_images = L4_2
      end
    end
  end
  L4_2 = L1_1.set_alive
  L5_2 = A0_2._layout
  L4_2(L5_2)
  L4_2 = L2_1.get_ult_icon_for_hero
  L5_2 = A0_2._hero
  L5_2 = L5_2.model
  L5_2 = L5_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "skill_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.image = L4_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.bg_image = L4_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.skill_progress_line
  L5_2.image = L6_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "skill_frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_1.rank_to_color
  L7_2 = A0_2._hero
  L7_2 = L7_2.model
  L7_2 = L7_2.rank
  L6_2 = L6_2(L7_2)
  L5_2.colour = L6_2
  L5_2 = L1_1.get_mp_progress
  L6_2 = A0_2._layout
  L5_2 = L5_2(L6_2)
  A0_2._mp_progress = L5_2
  L5_2 = L1_1.get_hp_progress
  L6_2 = A0_2._layout
  L5_2 = L5_2(L6_2)
  A0_2._hp_progress = L5_2
  L5_2 = A0_2._parent
  L6_2 = L5_2
  L5_2 = L5_2.set_hero_button_click
  L7_2 = A0_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_mp_scene
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_icon_scene
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_glow
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_stun_scene
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_hp_level
  L7_2 = 0
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._hp_progress
  L6_2 = L5_2
  L5_2 = L5_2.force
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_mp_level
  L7_2 = A0_2._hero
  L7_2 = L7_2.model
  L7_2 = L7_2.mp
  L8_2 = A0_2._hero
  L8_2 = L8_2.model
  L8_2 = L8_2.attribs
  L8_2 = L8_2.MP
  L7_2 = L7_2 / L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._mp_progress
  L6_2 = L5_2
  L5_2 = L5_2.force
  L5_2(L6_2)
end

L6_1.setup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._stun_scene
  if L1_2 then
    L1_2 = A0_2._stun_scene
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2._stun_scene = nil
  end
  L1_2 = A0_2._mp_progress_fill
  if L1_2 then
    L1_2 = A0_2._mp_progress_fill
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2._mp_progress_fill = nil
  end
  L1_2 = A0_2._hero_icon
  if L1_2 then
    L1_2 = A0_2._hero_icon
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2._hero_icon = nil
  end
  L1_2 = A0_2._glow_frame
  if L1_2 then
    L1_2 = A0_2._glow_frame
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2._glow_frame = nil
  end
  L1_2 = A0_2._cancel_processor
  if L1_2 then
    L1_2 = A0_2._cancel_processor
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._cancel_processor = nil
  end
  A0_2._destroyed = true
end

L6_1.destroy = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "stun_animation"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = {}
    A0_2._stun_scene = L2_2
    L2_2 = A0_2._stun_scene
    
    function L3_2(A0_3, A1_3)
    end
    
    L2_2.update = L3_2
    L2_2 = A0_2._stun_scene
    
    function L3_2(A0_3)
      local L1_3
    end
    
    L2_2.stop_animation = L3_2
    L2_2 = A0_2._stun_scene
    
    function L3_2(A0_3, A1_3)
    end
    
    L2_2.play_animation = L3_2
    L2_2 = A0_2._stun_scene
    
    function L3_2(A0_3)
      local L1_3
    end
    
    L2_2.destroy = L3_2
    return
  end
  L2_2 = {}
  A0_2._stun_scene = L2_2
  L2_2 = A0_2._stun_scene
  L2_2.widget = L1_2
  L2_2 = A0_2._stun_scene
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.effect
    if L2_3 then
      L2_3 = A0_3.effect
      L2_3 = L2_3.controller
      L3_3 = L2_3
      L2_3 = L2_3.Update
      L4_3 = A1_3
      L2_3(L3_3, L4_3)
    end
  end
  
  L2_2.update = L3_2
  L2_2 = A0_2._stun_scene
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.widget
    L1_3.object = nil
    A0_3.effect = nil
  end
  
  L2_2.stop_animation = L3_2
  L2_2 = A0_2._stun_scene
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    if not A1_3 then
      L3_3 = A0_3
      L2_3 = A0_3.stop_animation
      L2_3(L3_3)
      return
    end
    L2_3 = A0_3.effect
    if L2_3 then
      L2_3 = A0_3.effect
      L2_3 = L2_3.name
      if L2_3 == A1_3 then
        return
      end
    end
    L2_3 = L3_1.load_skeleton_animation
    L3_3 = {}
    L3_3.skelet = A1_3
    L3_3.scale = 0.1
    L2_3 = L2_3(L3_3)
    A0_3.effect = L2_3
    L2_3 = A0_3.effect
    L2_3 = L2_3.controller
    L3_3 = L2_3
    L2_3 = L2_3.StartAnimation
    L4_3 = "Loop"
    L5_3 = 0
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = A0_3.effect
    L2_3.name = A1_3
    L2_3 = A0_3.effect
    L2_3 = L2_3.transform
    L3_3 = {}
    L4_3 = A0_3.widget
    L4_3 = L4_3.width
    L4_3 = L4_3 / 2
    L5_3 = A0_3.widget
    L5_3 = L5_3.height
    L5_3 = L5_3 / 2
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L2_3.Translate = L3_3
    L2_3 = A0_3.widget
    L3_3 = A0_3.effect
    L3_3 = L3_3.container
    L2_3.object = L3_3
  end
  
  L2_2.play_animation = L3_2
  L2_2 = A0_2._stun_scene
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.effect
    if L1_3 then
      L1_3 = A0_3.effect
      L2_3 = L1_3
      L1_3 = L1_3.release
      L1_3(L2_3)
      A0_3.effect = nil
    end
  end
  
  L2_2.destroy = L3_2
end

L6_1.setup_stun_scene = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._hero
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._mp_progress_scene = L2_2
  L2_2 = A0_2._mp_progress_scene
  L3_2 = Sandbox
  L3_2 = L3_2.BlendMode
  L3_2 = L3_2.BLEND_MODE_ADDITIVE_ALPHA
  L2_2.Mode = L3_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "mp_progress_scene"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = {}
    A0_2._mp_progress_fill = L3_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.dead = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.update = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.show = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.animate_full = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3, ...)
      local L1_3
    end
    
    L3_2.show_fill = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3, ...)
      local L1_3
    end
    
    L3_2.deactivate = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.activate_use = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.deactivate_use = L4_2
    L3_2 = A0_2._mp_progress_fill
    
    function L4_2(A0_3)
      local L1_3
    end
    
    L3_2.destroy = L4_2
    return
  end
  L3_2 = A0_2._mp_progress_scene
  L2_2.object = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skill_icon_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/animations/hero_button_skill.nxa"
  L5_2.scale = 0.15
  L5_2.mix = 0
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ContainerBlend
  L8_2 = L8_2()
  L9_2 = Sandbox
  L9_2 = L9_2.BlendMode
  L9_2 = L9_2.BLEND_MODE_ADDITIVE_ALPHA
  L7_2.Mode = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.skeleton_container = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.transform
  L6_2 = {}
  L7_2 = L3_2.width
  L7_2 = L7_2 / 2
  L8_2 = L3_2.height
  L8_2 = L8_2 / 2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = L4_2.container
  L3_2.object = L5_2
  L5_2 = {}
  L6_2 = L2_2.width
  L5_2.width = L6_2
  L6_2 = L2_2.height
  L5_2.height = L6_2
  L6_2 = L2_2.height
  L6_2 = L6_2 / 2
  L5_2.y = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ThreadsMgr
  L6_2 = L6_2()
  L5_2.thread = L6_2
  L6_2 = L4_2.controller
  L5_2.effect = L6_2
  L5_2.skill_icon_scene_w = L3_2
  A0_2._mp_progress_fill = L5_2
  L5_2 = A0_2._mp_progress_fill
  L7_2 = A0_2
  L6_2 = A0_2.need_manual_target
  L6_2 = L6_2(L7_2)
  L5_2._target_mode = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.thread
    L3_3 = L2_3
    L2_3 = L2_3.Update
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.effect
    L3_3 = L2_3
    L2_3 = L2_3.Update
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L5_2.update = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = log
    L2_3 = L2_3.debug
    L3_3 = L1_2.model
    L4_3 = L3_3
    L3_3 = L3_3.name
    L3_3 = L3_3(L4_3)
    L4_3 = "progress_fill->"
    L5_3 = "show"
    L2_3(L3_3, L4_3, L5_3)
    if A1_3 then
      L2_3 = A0_3.effect
      L3_3 = L2_3
      L2_3 = L2_3.StartAnimation
      L4_3 = "full_start"
      L5_3 = 1
      L2_3(L3_3, L4_3, L5_3)
    end
    L2_3 = A0_3._target_mode
    if L2_3 then
      L2_3 = A0_3.effect
      L3_3 = L2_3
      L2_3 = L2_3.AddAnimation
      L4_3 = "target_loop"
      L5_3 = 0
      L2_3(L3_3, L4_3, L5_3)
    else
      L2_3 = A0_3.effect
      L3_3 = L2_3
      L2_3 = L2_3.AddAnimation
      L4_3 = "full_loop"
      L5_3 = 0
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L5_2.show = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3
  end
  
  L5_2.animate_full = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = L1_2.model
    L3_3 = L2_3
    L2_3 = L2_3.name
    L2_3 = L2_3(L3_3)
    L3_3 = "progress_fill->"
    L4_3 = "deactivate"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.thread
    L2_3 = L1_3
    L1_3 = L1_3.Clear
    L1_3(L2_3)
    L1_3 = A0_3.effect
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "idle"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2.deactivate = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3
  end
  
  L5_2.show_fill = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = L1_2.model
    L3_3 = L2_3
    L2_3 = L2_3.name
    L2_3 = L2_3(L3_3)
    L3_3 = "progress_fill->"
    L4_3 = "activate_use"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.effect
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "use_start"
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.effect
    L2_3 = L1_3
    L1_3 = L1_3.AddAnimation
    L3_3 = "use_loop"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2.activate_use = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = L1_2.model
    L3_3 = L2_3
    L2_3 = L2_3.name
    L2_3 = L2_3(L3_3)
    L3_3 = "progress_fill->"
    L4_3 = "deactivate_use"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.thread
    L2_3 = L1_3
    L1_3 = L1_3.Clear
    L1_3(L2_3)
    L1_3 = A0_3.effect
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "use_end"
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.effect
    L2_3 = L1_3
    L1_3 = L1_3.AddAnimation
    L3_3 = "idle"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2.deactivate_use = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.skill_icon_scene_w
    L1_3.visible = false
  end
  
  L5_2.dead = L6_2
  L5_2 = A0_2._mp_progress_fill
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.effect
    if L1_3 then
      L1_3 = A0_3.effect
      L2_3 = L1_3
      L1_3 = L1_3.Clear
      L1_3(L2_3)
      A0_3.effect = nil
    end
    L1_3 = A0_3.thread
    if L1_3 then
      L1_3 = A0_3.thread
      L2_3 = L1_3
      L1_3 = L1_3.Clear
      L1_3(L2_3)
      A0_3.thread = nil
    end
  end
  
  L5_2.destroy = L6_2
end

L6_1.setup_mp_scene = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "glow_object"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.glow_widget = L2_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skill_active"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.active_widget = L2_2
  A0_2._hero_icon = L1_2
  L1_2 = A0_2._hero_icon
  L1_2 = L1_2.glow_widget
  L1_2.visible = true
  L1_2 = A0_2._hero_icon
  L1_2 = L1_2.active_widget
  L1_2.visible = true
  L1_2 = L3_1.load_skeleton_animation
  L2_2 = {}
  L2_2.skelet = "/images/animations/hero_icon.nxa"
  L2_2.scale = 0.3
  L2_2.mix = 0
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerBlend
  L5_2 = L5_2()
  L6_2 = Sandbox
  L6_2 = L6_2.BlendMode
  L6_2 = L6_2.BLEND_MODE_ADDITIVE_ALPHA
  L4_2.Mode = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.skeleton_container = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.transform
  L3_2 = {}
  L4_2 = A0_2._hero_icon
  L4_2 = L4_2.glow_widget
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  L5_2 = A0_2._hero_icon
  L5_2 = L5_2.glow_widget
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = L1_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L2_2.Translate = L3_2
  L2_2 = A0_2._hero_icon
  L2_2.glow_effect = L1_2
  L2_2 = A0_2._hero_icon
  L3_2 = L1_2.controller
  L2_2.controller = L3_2
  L2_2 = A0_2._hero_icon
  L2_2 = L2_2.glow_widget
  L3_2 = L1_2.container
  L2_2.object = L3_2
  L2_2 = A0_2._hero_icon
  L2_2 = L2_2.active_widget
  L2_2 = L2_2.Color
  L3_2 = A0_2._hero_icon
  L4_2 = L2_1.updater
  L5_2 = L2_2
  L6_2 = "Alpha"
  L7_2 = 4
  L8_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L3_2.active_updater = L4_2
  L3_2 = A0_2._hero_icon
  L3_2 = L3_2.active_updater
  L4_2 = L3_2
  L3_2 = L3_2.force
  L3_2(L4_2)
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.glow_effect
    L2_3 = L2_3.controller
    L3_3 = L2_3
    L2_3 = L2_3.Update
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.active_updater
    L3_3 = L2_3
    L2_3 = L2_3.update
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L3_2.update = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.active_updater
    L1_3.value = 1
    L1_3 = A0_3.active_widget
    L1_3.active = true
  end
  
  L3_2.activate = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.active_updater
    L1_3.value = 0
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "idle"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L3_2.deactivate = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "full_start"
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.AddAnimation
    L3_3 = "full_loop"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L3_2.show = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "use_start"
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.AddAnimation
    L3_3 = "use_loop"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L3_2.activate_use = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.StartAnimation
    L3_3 = "use_end"
    L4_3 = 1
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = A0_3.glow_effect
    L1_3 = L1_3.controller
    L2_3 = L1_3
    L1_3 = L1_3.AddAnimation
    L3_3 = "idle"
    L4_3 = 0
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L3_2.deactivate_use = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.active_widget
    L2_3 = L2_3.Color
    L3_3 = A0_3.active_updater
    L3_3 = L3_3.current
    L2_3.Color = A1_3
    L2_3.Alpha = L3_3
  end
  
  L3_2.set_color = L4_2
  L3_2 = A0_2._hero_icon
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.glow_effect
    if L1_3 then
      L1_3 = A0_3.glow_effect
      L2_3 = L1_3
      L1_3 = L1_3.release
      L1_3(L2_3)
      A0_3.glow_effect = nil
    end
  end
  
  L3_2.destroy = L4_2
end

L6_1.setup_icon_scene = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_avatar_icon_state
  L1_2(L2_2)
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.setProperty
  L3_2 = "NeedMouse"
  L4_2 = "false"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L1_1.set_dead_with_img
  L2_2 = A0_2._layout
  L1_2(L2_2)
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.dead
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._stun_scene
  L2_2 = L1_2
  L1_2 = L1_2.stop_animation
  L1_2(L2_2)
  L1_2 = L8_1
  A0_2._state = L1_2
end

L6_1.dead = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._parent
  L2_2 = L1_2
  L1_2 = L1_2.check_can_cast_manual
  L3_2 = A0_2._hero
  L3_2 = L3_2.model
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  if not L1_2 then
    L3_2 = A0_2._hero
    L3_2 = L3_2.model
    L3_2 = L3_2.disable_cast_manual_reason
    L2_2 = L3_2 or L2_2
    if L3_2 then
      L4_2 = A0_2._hero
      L4_2 = L4_2.model
      L4_2 = L4_2.do_not_show_stun
      L2_2 = not L4_2 and L2_2
    end
    L4_2 = A0_2._last_disable_rason
    if L4_2 ~= L3_2 then
      L4_2 = log
      L4_2 = L4_2.debug
      L5_2 = "[disable_reason]"
      L6_2 = A0_2._hero
      L6_2 = L6_2.model
      L7_2 = L6_2
      L6_2 = L6_2.name
      L6_2 = L6_2(L7_2)
      L7_2 = L3_2
      L8_2 = L2_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
      A0_2._last_disable_rason = L3_2
    end
  end
  L3_2 = A0_2._stun_scene
  L4_2 = L3_2
  L3_2 = L3_2.play_animation
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  return L1_2
end

L6_1.update_can_cast = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._mp_progress
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._hero_icon
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._mp_progress_fill
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._glow_frame
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._stun_scene
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._state
  L3_2 = L9_1
  if L2_2 ~= L3_2 then
    L2_2 = A0_2._state
    L3_2 = L10_1
    if L2_2 ~= L3_2 then
      goto lbl_39
    end
  end
  L2_2 = A0_2._active_time
  L2_2 = L2_2 + A1_2
  A0_2._active_time = L2_2
  L2_2 = A0_2._active_time
  if 5 < L2_2 then
    L2_2 = A0_2._mp_progress_fill
    L3_2 = L2_2
    L2_2 = L2_2.animate_full
    L2_2(L3_2)
    A0_2._active_time = 0
  end
  ::lbl_39::
  L2_2 = A0_2._hp_progress
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._state
  L3_2 = L8_1
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_hp_level
    L4_2 = 0
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_mp_level
    L4_2 = 0
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2._hero
  if L2_2 then
    L2_2 = A0_2._hero
    L2_2 = L2_2.model
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.set_hp_level
      L4_2 = A0_2._hero
      L4_2 = L4_2.model
      L4_2 = L4_2.hp
      L5_2 = A0_2._hero
      L5_2 = L5_2.model
      L5_2 = L5_2.attribs
      L5_2 = L5_2.HP
      L4_2 = L4_2 / L5_2
      L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L2_2 = A0_2.set_mp_level
      L4_2 = A0_2._hero
      L4_2 = L4_2.model
      L4_2 = L4_2.mp
      L5_2 = A0_2._hero
      L5_2 = L5_2.model
      L5_2 = L5_2.attribs
      L5_2 = L5_2.MP
      L4_2 = L4_2 / L5_2
      L2_2(L3_2, L4_2)
      L2_2 = A0_2._hero
      L2_2 = L2_2.model
      L3_2 = L2_2
      L2_2 = L2_2.is_alive
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.dead
        L2_2(L3_2)
        return
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_tick
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._last_tick
  if L2_2 ~= L3_2 then
    L3_2 = A0_2._hero
    L3_2 = L3_2.model
    L4_2 = A0_2._state
    L5_2 = L7_1
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_can_cast
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.activate_can_cast
        L4_2(L5_2)
      else
        L4_2 = L3_2.current_skill
        if L4_2 then
          L4_2 = L3_2.current_skill
          L5_2 = L4_2
          L4_2 = L4_2.can_trigger
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L5_2 = A0_2
            L4_2 = A0_2.activate_trigger
            L4_2(L5_2)
          end
        end
      end
    else
      L4_2 = A0_2._state
      L5_2 = L9_1
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.update_can_cast
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.deactivate_can_cast
          L4_2(L5_2)
        end
      else
        L4_2 = A0_2._state
        L5_2 = L10_1
        if L4_2 == L5_2 then
          L4_2 = L3_2.current_skill
          if L4_2 then
            L4_2 = L3_2.current_skill
            L5_2 = L4_2
            L4_2 = L4_2.can_trigger
            L4_2 = L4_2(L5_2)
          end
          if not L4_2 then
            L5_2 = A0_2
            L4_2 = A0_2.deactivate_trigger
            L4_2(L5_2)
          end
        else
          L4_2 = A0_2._state
          L5_2 = L11_1
          if L4_2 == L5_2 then
            L4_2 = L3_2.manual_skill_locked
            if not L4_2 then
              L5_2 = A0_2
              L4_2 = A0_2.real_use
              L4_2(L5_2)
            end
          else
            L4_2 = A0_2._state
            L5_2 = L12_1
            if L4_2 == L5_2 then
            end
          end
        end
      end
    end
    A0_2._last_tick = L2_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_avatar_icon
  L3_2(L4_2)
end

L6_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1
  A0_2._state = L1_2
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.show
  L3_2 = A0_2._first_ready
  L3_2 = not L3_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._first_ready
  if not L1_2 then
    A0_2._first_ready = true
    A0_2._active_time = 0
    L1_2 = A0_2._hero_icon
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.set_color
  L3_2 = "#ffffff"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.activate
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.activate
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = A0_2._hero
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "activate_can_cast"
  L1_2(L2_2, L3_2)
end

L6_1.activate_can_cast = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._first_ready = false
  L1_2 = L7_1
  A0_2._state = L1_2
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = A0_2._hero
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "deactivate_can_cast"
  L1_2(L2_2, L3_2)
end

L6_1.deactivate_can_cast = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1
  A0_2._state = L1_2
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.set_color
  L3_2 = "#00ffff"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.activate
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.activate
  L1_2(L2_2)
end

L6_1.activate_trigger = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1
  A0_2._state = L1_2
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.deactivate
  L1_2(L2_2)
end

L6_1.deactivate_trigger = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._hp_progress
  L3_2 = L2_2
  L2_2 = L2_2.set_value
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.set_hp_level = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._mp_progress
  L2_2 = L2_2.value
  L3_2 = A0_2._mp_progress
  L4_2 = L3_2
  L3_2 = L3_2.set_value
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._mp_progress
  L3_2 = L3_2.value
  if L2_2 < L3_2 then
    L3_2 = A0_2._mp_progress
    L3_2 = L3_2.value
    L3_2 = L3_2 - L2_2
    if 15 < L3_2 then
      L3_2 = A0_2._mp_progress_fill
      L4_2 = L3_2
      L3_2 = L3_2.show_fill
      L3_2(L4_2)
    end
  end
end

L6_1.set_mp_level = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._first_ready = false
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.activate_use
  L1_2(L2_2)
  L1_2 = A0_2._glow_frame
  L2_2 = L1_2
  L1_2 = L1_2.activate_use
  L1_2(L2_2)
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.activate_use
  L1_2(L2_2)
  L1_2 = L11_1
  A0_2._state = L1_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = A0_2._hero
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "use"
  L1_2(L2_2, L3_2)
end

L6_1.use = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = A0_2._hero
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "target"
  L1_2(L2_2, L3_2)
end

L6_1.start_select_manual_target = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.deactivate_can_cast
  L1_2(L2_2)
end

L6_1.reset_select_manual_target = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.deactivate_can_cast
  L1_2(L2_2)
  L1_2 = A0_2._mp_progress_fill
  L2_2 = L1_2
  L1_2 = L1_2.deactivate_use
  L1_2(L2_2)
  L1_2 = A0_2._hero_icon
  L2_2 = L1_2
  L1_2 = L1_2.deactivate_use
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = A0_2._hero
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.name
  L2_2 = L2_2(L3_2)
  L3_2 = "real_use"
  L1_2(L2_2, L3_2)
end

L6_1.real_use = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._state
  L2_2 = L7_1
  L1_2 = L1_2 ~= L2_2
  return L1_2
end

L6_1.can_cast = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._hero
  return L1_2
end

L6_1.get_hero = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2._parent
  if L1_2 then
    L1_2 = A0_2._parent
    L1_2 = L1_2.battle
    if L1_2 then
      L1_2 = A0_2._parent
      L1_2 = L1_2.battle
      L1_2 = L1_2.autoplay
      return L1_2
    end
  end
end

L6_1.is_autoplay = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._avatar_icon_w
  if L2_2 then
    L2_2 = A0_2._avatar_icon_state
    if L2_2 ~= A1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  A0_2._avatar_icon_state = A1_2
  L2_2 = A0_2._avatar_icon_w
  L3_2 = A0_2._avatar_icon_images
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = "normal"
  end
  L3_2 = L3_2[L4_2]
  L2_2.image = L3_2
end

L6_1.set_avatar_icon_state = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._hero
  if L1_2 then
    L1_2 = A0_2._hero
    L1_2 = L1_2.model
  end
  L2_2 = nil
  if L1_2 then
    L4_2 = L1_2
    L3_2 = L1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2._ult_icon_name
      if L3_2 then
        L3_2 = A0_2._state
        L4_2 = L9_1
        if L3_2 == L4_2 then
          L4_2 = A0_2
          L3_2 = A0_2.is_autoplay
          L3_2 = L3_2(L4_2)
          if not L3_2 then
            L2_2 = "ult"
        end
      end
      else
        L3_2 = A0_2._hurt_icon_name
        if L3_2 then
          L3_2 = L1_2.hp
          L4_2 = L1_2.attribs
          L4_2 = L4_2.HP
          L3_2 = L3_2 / L4_2
          if L3_2 <= 0.2 then
            A0_2._avatar_icon_hurt = true
          elseif 0.5 <= L3_2 then
            A0_2._avatar_icon_hurt = nil
          end
          L4_2 = A0_2._avatar_icon_hurt
          if L4_2 then
            L2_2 = "hurt"
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.set_avatar_icon_state
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L6_1.update_avatar_icon = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "frame_glow"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.size
  L3_2 = 10
  L4_2 = Sandbox
  L4_2 = L4_2.mygui
  L4_2 = L4_2.RenderManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.renderLayout
  L6_2 = {}
  L7_2 = L2_2.width
  L8_2 = L3_2 * 2
  L7_2 = L7_2 + L8_2
  L8_2 = L2_2.height
  L9_2 = L3_2 * 2
  L8_2 = L8_2 + L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L8_2 = L1_2
  L7_2 = L1_2.getUserString
  L9_2 = "GlowLayout"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = L1_1.fill_layout
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "hero_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._hero
  L7_2 = L7_2.model
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.render
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ContainerBlend
  L8_2 = L8_2()
  L9_2 = Sandbox
  L9_2 = L9_2.BlendMode
  L9_2 = L9_2.BLEND_MODE_ADDITIVE_ALPHA
  L7_2.Mode = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.scene = L6_2
  A0_2._glow_frame = L5_2
  L5_2 = L4_2.image
  L6_2 = application
  L6_2 = L6_2.app
  L7_2 = L6_2
  L6_2 = L6_2.build_glow
  L8_2 = L5_2
  L9_2 = shaders
  L9_2 = L9_2.glow
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2 = L6_2
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Hotspot = L6_2
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Sprite
  L8_2 = L8_2()
  L7_2.Image = L5_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._glow_frame
  L7_2 = L7_2.scene
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L1_2.visible = true
  L7_2 = A0_2._glow_frame
  L7_2 = L7_2.scene
  L1_2.object = L7_2
  L7_2 = A0_2._glow_frame
  L8_2 = L2_1.updater
  L9_2 = A0_2._glow_frame
  L9_2 = L9_2.scene
  L10_2 = L9_2
  L9_2 = L9_2.GetColorModificator
  L9_2 = L9_2(L10_2)
  L10_2 = "Alpha"
  L11_2 = 2
  L12_2 = 0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L7_2.updater = L8_2
  L7_2 = A0_2._glow_frame
  L7_2 = L7_2.updater
  L7_2.value = 0
  L7_2 = A0_2._glow_frame
  L7_2 = L7_2.updater
  L8_2 = L7_2
  L7_2 = L7_2.force
  L7_2(L8_2)
  A0_2._disable_glow = false
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3
    A0_3._disable_glow = true
  end
  
  L7_2.disable_glow = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.updater
    L3_3 = L2_3
    L2_3 = L2_3.update
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.updater
    L2_3 = L2_3.value
    L3_3 = A0_3.updater
    L3_3 = L3_3.current
    if L2_3 == L3_3 then
      L2_3 = A0_3._active
      if L2_3 then
        L2_3 = A0_3.updater
        L2_3 = L2_3.value
        if L2_3 == 1 then
          L2_3 = A0_3.updater
          L2_3.value = 0.1
        else
          L2_3 = A0_3.updater
          L2_3.value = 1
        end
      end
    end
  end
  
  L7_2.update = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A0_3._disable_glow
    if not L1_3 then
      L1_3 = A0_3.updater
      L1_3.value = 1
      L1_3 = A0_3.updater
      L1_3.speed = 2
      A0_3._active = true
    end
  end
  
  L7_2.activate = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A0_3._disable_glow
    if not L1_3 then
      L1_3 = A0_3.updater
      L1_3.value = 1
      L1_3 = A0_3.updater
      L1_3.speed = 4
      A0_3._active = true
    end
  end
  
  L7_2.activate_use = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A0_3.updater
    L1_3.value = 0
    A0_3._active = false
  end
  
  L7_2.deactivate = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = A0_3.updater
    L1_3.value = 0
    A0_3._active = false
  end
  
  L7_2.deactivate_use = L8_2
  L7_2 = A0_2._glow_frame
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.scene
    if L1_3 then
      L1_3 = A0_3.scene
      L2_3 = L1_3
      L1_3 = L1_3.Clear
      L1_3(L2_3)
    end
  end
  
  L7_2.destroy = L8_2
end

L6_1.setup_glow = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "hero_button:animate_cancel"
  L1_2(L2_2)
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "root"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ControllerTranslate
  L3_2 = L1_2.Transform
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.build_sequency
  L4_2 = {}
  L5_2 = A0_2._cancel_processor
  L4_2.processor = L5_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = L2_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2.Begin = L8_2
  L8_2 = {}
  L9_2 = -5
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2.End = L8_2
  L6_2[1] = L7_2
  L5_2.time = 0.05
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2
  L9_2 = {}
  L10_2 = -5
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Begin = L9_2
  L9_2 = {}
  L10_2 = 5
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.End = L9_2
  L7_2[1] = L8_2
  L6_2.time = 0.1
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = L2_2
  L10_2 = {}
  L11_2 = 5
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Begin = L10_2
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.End = L10_2
  L8_2[1] = L9_2
  L7_2.time = 0.05
  L7_2[1] = L8_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = L1_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2._cancel_processor = L3_2
end

L6_1.animate_cancel = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.skins
  L2_2 = L2_2.by_id
  L3_2 = A1_2.active_skin
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.has_ult_version
    if L3_2 then
      L3_2 = L2_2.icon
      L4_2 = "_ult"
      L3_2 = L3_2 .. L4_2
      L4_2 = L2_2.icon
      L5_2 = "_hurt"
      L4_2 = L4_2 .. L5_2
      return L3_2, L4_2
  end
  elseif not L2_2 then
    L3_2 = L5_1
    L4_2 = L3_2
    L3_2 = L3_2.find_default_skin
    L5_2 = A1_2.def
    L5_2 = L5_2.id
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L3_2.has_ult_version
      if L4_2 then
        L4_2 = L3_2.icon
        L5_2 = "_ult"
        L4_2 = L4_2 .. L5_2
        L5_2 = L3_2.icon
        L6_2 = "_hurt"
        L5_2 = L5_2 .. L6_2
        return L4_2, L5_2
      end
    end
  end
end

L6_1.get_special_icons_names = L14_1
return L6_1
