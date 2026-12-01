local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.hero_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.hero_button"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._layout
  L2_2.needMouse = A1_2
end

L5_1.set_layout_enable = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.dead
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "arrow"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.visible
    if L2_2 then
      L1_2.colour = "#808080"
    end
  end
end

L5_1.dead = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "level_icon"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.findSkinWidget
    L4_2 = "level_icon"
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2._hero
  L3_2 = L3_2.model
  if L2_2 then
    L2_2.enabled = true
    L4_2 = L3_2.level
    if L4_2 then
      L2_2.visible = true
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "level_tb"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L5_2 = tostring
        L6_2 = L3_2.level
        L5_2 = L5_2(L6_2)
        L4_2.caption = L5_2
      else
        L5_2 = tostring
        L6_2 = L3_2.level
        L5_2 = L5_2(L6_2)
        L2_2.caption = L5_2
      end
    else
      L2_2.visible = false
    end
  end
end

L5_1.update_level_layout = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._layout
  L1_2.enabled = true
  L2_2 = A0_2
  L1_2 = A0_2.get_layout
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.set_alive_with_img
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = A0_2._mp_progress_fill
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
  A0_2._state = "none"
  L2_2 = L1_1.fill_layout
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._hero
  L4_2 = L4_2.model
  L2_2(L3_2, L4_2)
end

L5_1.update_reborn_visual = L6_1

function L6_1(A0_2)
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
  L1_2 = L4_1.load_skeleton_animation
  L2_2 = {}
  L2_2.skelet = "/images/animations/hero_icon.nxa"
  L2_2.scale = 0.25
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
  L4_2 = L3_1.updater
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

L5_1.setup_icon_scene = L6_1
return L5_1
