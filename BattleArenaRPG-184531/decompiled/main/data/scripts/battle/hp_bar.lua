local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = 44
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = Sandbox
L6_1 = L6_1.Vector2f
L7_1 = Sandbox
L7_1 = L7_1.Color
L8_1 = "#ff0000"
L7_1 = L7_1(L8_1)
L8_1 = Sandbox
L8_1 = L8_1.Color
L9_1 = "#FFFF00"
L8_1 = L8_1(L9_1)
L9_1 = Sandbox
L9_1 = L9_1.Color
L10_1 = "#ffff00"
L9_1 = L9_1(L10_1)
L10_1 = Sandbox
L10_1 = L10_1.Color
L11_1 = "#FFFF00"
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.unit = A2_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._container = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  A0_2._transform = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  A0_2._color = L3_2
  A0_2._is_player = A1_2
  L3_2 = L1_1.settings
  L3_2 = L3_2.time_hp_visible
  if not L3_2 then
    L3_2 = 1
  end
  A0_2._hp_visible_time = L3_2
  L3_2 = L1_1.settings
  L3_2 = L3_2.time_hp_fade
  if not L3_2 then
    L3_2 = 0.5
  end
  A0_2._hp_fade_time = L3_2
  A0_2._hp_percent = 0.99
  A0_2._hp_target = 0.99
  A0_2._hp_update_speed = 0.5
  A0_2._hp_update_boost = 0
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.SpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.bar_bg_r
  L4_2.Image = L6_2
  L6_2 = L6_1
  L7_2 = L4_1
  L7_2 = -L7_2
  L7_2 = L7_2 * 0.5
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.bar_bg_r
  L8_2 = L8_2.Height
  L8_2 = -L8_2
  L8_2 = L8_2 * 0.5
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.Pos = L6_2
  L6_2 = {}
  L7_2 = L4_1
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.bar_bg_r
  L8_2 = L8_2.Height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Size = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg = L3_2
  if A1_2 then
    L3_2 = "#3AC53C"
    if L3_2 then
      goto lbl_69
    end
  end
  L3_2 = "#E43B35"
  ::lbl_69::
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = battle
  L6_2 = L6_2.HPBar
  L6_2 = L6_2()
  L5_2.color1 = L3_2
  L7_2 = L6_1
  L8_2 = L4_1
  L8_2 = -L8_2
  L8_2 = L8_2 * 0.5
  L8_2 = L8_2 + 1
  L9_2 = images
  L9_2 = L9_2.battle
  L9_2 = L9_2.bar_fg_mask
  L9_2 = L9_2.Height
  L9_2 = -L9_2
  L9_2 = L9_2 * 0.5
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.Pos = L7_2
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_fg_mask
  L5_2.image = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2._fg = L4_2
  A0_2._hp_percent = 0.99
  A0_2._hp_update_speed = 0.5
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.SpriteBox
  L6_2 = L6_2()
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_fg_overlay
  L5_2.Image = L7_2
  L7_2 = L6_1
  L8_2 = L4_1
  L8_2 = -L8_2
  L8_2 = L8_2 * 0.5
  L8_2 = L8_2 + 1
  L9_2 = images
  L9_2 = L9_2.battle
  L9_2 = L9_2.bar_fg_overlay
  L9_2 = L9_2.Height
  L9_2 = -L9_2
  L9_2 = L9_2 * 0.5
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.Pos = L7_2
  L7_2 = {}
  L8_2 = 5
  L9_2 = images
  L9_2 = L9_2.battle
  L9_2 = L9_2.bar_fg_overlay
  L9_2 = L9_2.Height
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Size = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2._fg_overlay = L4_2
  L4_2 = A0_2._fg_overlay
  L4_2 = L4_2.Size
  A0_2._fg_overlay_size = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._bg
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._fg
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._fg_overlay
  L4_2(L5_2, L6_2)
  L4_2 = L4_1
  A0_2.hp_bar_width = L4_2
  L4_2 = L4_1
  A0_2.base_hp_bar_width = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L4_2 = L4_2()
  A0_2._position = L4_2
end

L5_1._init = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_render_scale
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.hp_bar_width
  L5_2 = L5_2 / 2
  L5_2 = L5_2 - 1
  L6_2 = A0_2._position
  L7_2 = A3_2.x
  L7_2 = A1_2 + L7_2
  L6_2.x = L7_2
  L6_2 = A0_2._position
  L7_2 = A3_2.y
  L7_2 = A2_2 + L7_2
  L7_2 = L7_2 + 3
  L6_2.y = L7_2
  L6_2 = A0_2._position
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2._position
  L8_2 = L8_2.x
  L8_2 = L8_2 - L5_2
  L8_2 = L8_2 * L4_2
  L8_2 = L8_2 + 0.5
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 / L4_2
  L7_2 = L7_2 + L5_2
  L6_2.x = L7_2
  L6_2 = A0_2._transform
  L7_2 = A0_2._position
  L6_2.Translate = L7_2
end

L5_1.update_pos = L11_1
L11_1 = 0.3

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._hp_target
  if L3_2 ~= A1_2 then
    L3_2 = A0_2._hp_percent
    if L3_2 ~= A1_2 then
      goto lbl_10
    end
  end
  L3_2 = A0_2._need_show_hp
  ::lbl_10::
  if L3_2 then
    L3_2 = A0_2._is_dead
    if not L3_2 then
      L3_2 = A0_2.unit
      L3_2 = L3_2.model
      L4_2 = L3_2
      L3_2 = L3_2.get_hp_bar_force_hide
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        A0_2._need_show_hp = nil
        A0_2._hp_target = A1_2
        L3_2 = A0_2._container
        L3_2.Visible = true
        L3_2 = A0_2._hp_visible_time
        A0_2._timer = L3_2
        L3_2 = A0_2._color
        L3_2.Alpha = 1
        L3_2 = 0.9
        L4_2 = 0.4
        L5_2 = A0_2._hp_percent
        L5_2 = A1_2 - L5_2
        L6_2 = L4_2 - L3_2
        L6_2 = L6_2 / L4_2
        L7_2 = 1 - L4_2
        L6_2 = L6_2 / L7_2
        L6_2 = 1 - L6_2
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2._timer
        L5_2 = L5_2 / L6_2
        A0_2._hp_update_speed = L5_2
        L5_2 = A0_2._hp_percent
        L5_2 = A1_2 - L5_2
        L5_2 = 2 * L5_2
        L6_2 = L4_2 - L3_2
        L5_2 = L5_2 * L6_2
        L5_2 = L5_2 / L4_2
        L6_2 = 1 - L4_2
        L5_2 = L5_2 / L6_2
        L6_2 = A0_2._timer
        L5_2 = L5_2 / L6_2
        L6_2 = A0_2._timer
        L5_2 = L5_2 / L6_2
        A0_2._hp_update_boost = L5_2
        L5_2 = math
        L5_2 = L5_2.abs
        L6_2 = A0_2._hp_update_speed
        L5_2 = L5_2(L6_2)
        L6_2 = L11_1
        if L5_2 < L6_2 then
          L5_2 = A0_2._hp_update_speed
          L6_2 = math
          L6_2 = L6_2.abs
          L7_2 = A0_2._hp_update_speed
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 / L6_2
          L6_2 = L11_1
          L5_2 = L5_2 * L6_2
          A0_2._hp_update_speed = L5_2
          A0_2._hp_update_boost = 0
        end
    end
  end
  else
    L3_2 = A0_2._timer
    if not L3_2 then
      L3_2 = A0_2.unit
      L3_2 = L3_2.model
      L4_2 = L3_2
      L3_2 = L3_2.get_hp_bar_force_hide
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2._hp_fade_time
      end
    end
    A0_2._timer = L3_2
    L3_2 = A0_2._timer
    if L3_2 then
      L3_2 = A0_2._timer
      L3_2 = L3_2 - A2_2
      A0_2._timer = L3_2
      L3_2 = A0_2._hp_percent
      L4_2 = A0_2._hp_update_speed
      L4_2 = L4_2 * A2_2
      L3_2 = L3_2 + L4_2
      L4_2 = A0_2._hp_update_boost
      L4_2 = L4_2 * A2_2
      L4_2 = L4_2 * A2_2
      L4_2 = L4_2 * 0.5
      L3_2 = L3_2 + L4_2
      L4_2 = A0_2._hp_update_boost
      L4_2 = L4_2 * A2_2
      L4_2 = L4_2 * A2_2
      L4_2 = L4_2 * 0.5
      L3_2 = L3_2 + L4_2
      L4_2 = A0_2._hp_update_speed
      L5_2 = A0_2._hp_update_boost
      L5_2 = L5_2 * A2_2
      L4_2 = L4_2 + L5_2
      A0_2._hp_update_speed = L4_2
      L4_2 = math
      L4_2 = L4_2.abs
      L5_2 = A0_2._hp_update_speed
      L4_2 = L4_2(L5_2)
      L5_2 = L11_1
      if L4_2 < L5_2 then
        L4_2 = A0_2._hp_update_speed
        L5_2 = math
        L5_2 = L5_2.abs
        L6_2 = A0_2._hp_update_speed
        L5_2 = L5_2(L6_2)
        L4_2 = L4_2 / L5_2
        L5_2 = L11_1
        L4_2 = L4_2 * L5_2
        A0_2._hp_update_speed = L4_2
        A0_2._hp_update_boost = 0
      end
      L4_2 = A0_2._hp_target
      L5_2 = A0_2._hp_percent
      if L4_2 < L5_2 then
        L4_2 = math
        L4_2 = L4_2.max
        L5_2 = A0_2._hp_target
        L6_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2)
        A0_2._hp_percent = L4_2
      else
        L4_2 = A0_2._hp_target
        L5_2 = A0_2._hp_percent
        if L4_2 > L5_2 then
          L4_2 = math
          L4_2 = L4_2.min
          L5_2 = A0_2._hp_target
          L6_2 = L3_2
          L4_2 = L4_2(L5_2, L6_2)
          A0_2._hp_percent = L4_2
        end
      end
      L4_2 = A0_2._hp_update_speed
      L5_2 = A0_2._timer
      L6_2 = A0_2._hp_fade_time
      if L5_2 < L6_2 then
        L5_2 = A0_2.unit
        L5_2 = L5_2.model
        L6_2 = L5_2
        L5_2 = L5_2.get_hp_bar_visible
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = A0_2._is_dead
          if not L5_2 then
            goto lbl_164
          end
        end
        L5_2 = A0_2._color
        L6_2 = A0_2._timer
        L7_2 = A0_2._hp_fade_time
        L6_2 = L6_2 / L7_2
        L5_2.Alpha = L6_2
      end
      ::lbl_164::
      L5_2 = A0_2._timer
      if L5_2 < 0 then
        A0_2._timer = nil
        L5_2 = A0_2._container
        L6_2 = A0_2.unit
        L6_2 = L6_2.model
        L7_2 = L6_2
        L6_2 = L6_2.get_hp_bar_visible
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = A0_2._is_dead
          L6_2 = not L6_2
        end
        L5_2.Visible = L6_2
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_visual
  L3_2(L4_2)
end

L5_1.update_hp = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._hp_target
  if not L1_2 then
    L1_2 = A0_2._hp_percent
  end
  L2_2 = A0_2._hp_percent
  L3_2 = A0_2.hp_bar_width
  L3_2 = L3_2 - 2
  L3_2 = L3_2 * L1_2
  L4_2 = A0_2.hp_bar_width
  L4_2 = L4_2 - 2
  L4_2 = L4_2 * L2_2
  L5_2 = L4_2
  if L3_2 < L4_2 then
    L6_2 = A0_2._fg
    L7_2 = A0_2._is_player
    if L7_2 then
      L7_2 = L7_1
      if L7_2 then
        goto lbl_23
      end
    end
    L7_2 = L8_1
    ::lbl_23::
    L6_2.color2 = L7_2
    L6_2 = A0_2._fg
    L6_2.width1 = L3_2
    L6_2 = A0_2._fg
    L7_2 = L4_2 - L3_2
    L6_2.width2 = L7_2
  elseif L3_2 > L4_2 then
    L6_2 = A0_2._fg
    L7_2 = A0_2._is_player
    if L7_2 then
      L7_2 = L9_1
      if L7_2 then
        goto lbl_40
      end
    end
    L7_2 = L10_1
    ::lbl_40::
    L6_2.color2 = L7_2
    L6_2 = A0_2._fg
    L6_2.width1 = L4_2
    L6_2 = A0_2._fg
    L7_2 = L3_2 - L4_2
    L6_2.width2 = L7_2
    L5_2 = L3_2
  else
    L6_2 = A0_2._fg
    L6_2.width1 = L3_2
    L6_2 = A0_2._fg
    L6_2.width2 = 0
  end
  L6_2 = A0_2._fg_overlay_size
  L6_2.w = L5_2
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_fg_overlay
  L7_2 = L7_2.Height
  L6_2.h = L7_2
  L7_2 = A0_2._fg_overlay
  L7_2.Size = L6_2
  L7_2 = A0_2._fg_overlay
  L8_2 = 1 < L5_2
  L7_2.Visible = L8_2
end

L5_1.update_visual = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_dead
  if not L1_2 then
    A0_2._is_dead = true
    L1_2 = A0_2._hp_fade_time
    A0_2._timer = L1_2
  end
end

L5_1.dead = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._is_dead
  if L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.model
  L2_2 = L1_2
  L1_2 = L1_2.get_hp_bar_visible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.force_show
    L1_2(L2_2)
    L1_2 = A0_2._color
    L1_2.Alpha = 1
    return
  end
  L1_2 = A0_2._hp_target
  if not L1_2 then
    L1_2 = A0_2._hp_percent
  end
  A0_2._hp_target = L1_2
  L1_2 = A0_2._hp_update_speed
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._hp_update_speed = L1_2
  L1_2 = A0_2._hp_update_boost
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._hp_update_boost = L1_2
  L1_2 = A0_2._container
  L1_2.Visible = true
  L1_2 = A0_2._hp_visible_time
  A0_2._timer = L1_2
  L1_2 = A0_2._color
  L1_2.Alpha = 1
end

L5_1.show = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2.Visible = true
end

L5_1.force_show = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2.Visible = false
end

L5_1.hide = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = application
  L1_2 = L1_2.render_scale
  return L1_2
end

L5_1.get_render_scale = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L8_2 = -A1_2
  L8_2 = L8_2 / 2
  L9_2 = A5_2.Width
  L9_2 = L9_2 / A4_2
  L8_2 = L8_2 - L9_2
  L9_2 = 1
  L10_2 = A2_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L8_2 = L8_2 + A3_2
    if A7_2 then
      L13_2 = L12_2 % A7_2
      if L13_2 == 0 then
        goto lbl_35
      end
    end
    L13_2 = Sandbox
    L13_2 = L13_2.SpriteFill
    L13_2 = L13_2()
    L13_2.Image = A5_2
    L14_2 = L6_1
    L15_2 = L8_2
    L16_2 = 0
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.Pos = L14_2
    L14_2 = {}
    L15_2 = A5_2.Width
    L15_2 = L15_2 / A4_2
    L16_2 = A5_2.Height
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.Size = L14_2
    L15_2 = A0_2
    L14_2 = A0_2.AddObject
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    goto lbl_36
    ::lbl_35::
    L8_2 = L8_2 + A6_2
    ::lbl_36::
  end
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._bg
  L2_2 = L6_1
  L3_2 = A0_2.hp_bar_width
  L3_2 = -L3_2
  L3_2 = L3_2 * 0.5
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.bar_bg_r
  L4_2 = L4_2.Height
  L4_2 = -L4_2
  L4_2 = L4_2 * 0.5
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.Pos = L2_2
  L1_2 = A0_2._bg
  L2_2 = {}
  L3_2 = A0_2.hp_bar_width
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.bar_bg_r
  L4_2 = L4_2.Height
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Size = L2_2
  L1_2 = A0_2._fg
  L2_2 = L6_1
  L3_2 = A0_2.hp_bar_width
  L3_2 = -L3_2
  L3_2 = L3_2 * 0.5
  L3_2 = L3_2 + 1
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.bar_fg_mask
  L4_2 = L4_2.Height
  L4_2 = -L4_2
  L4_2 = L4_2 * 0.5
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.Pos = L2_2
  L1_2 = A0_2._fg_overlay
  L2_2 = L6_1
  L3_2 = A0_2.hp_bar_width
  L3_2 = -L3_2
  L3_2 = L3_2 * 0.5
  L3_2 = L3_2 + 1
  L4_2 = images
  L4_2 = L4_2.battle
  L4_2 = L4_2.bar_fg_overlay
  L4_2 = L4_2.Height
  L4_2 = -L4_2
  L4_2 = L4_2 * 0.5
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.Pos = L2_2
end

L5_1._realign_bar = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = {}
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2 / A1_2
  L5_2 = L5_2(L6_2)
  L4_2.stepCount = L5_2
  L4_2.width = A2_2
  L5_2 = A2_2 - 2
  L6_2 = L4_2.stepCount
  L6_2 = L6_2 + 1
  L5_2 = L5_2 / L6_2
  L4_2.stepWidth = L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L4_2.stepWidth
  L7_2 = L7_2 * A3_2
  L7_2 = L7_2 + 0.5
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 / A3_2
  L7_2 = 1 / A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.stepWidthRounded = L5_2
  return L4_2
end

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = L13_1
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A0_2.base_hp_bar_width
  L10_2 = A5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2._realign_bar
  L7_2(L8_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  A0_2.hp_dividers_contaner = L7_2
  L7_2 = A0_2.hp_dividers_contaner
  L7_2.Order = 100
  L7_2 = A0_2._container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2.hp_dividers_contaner
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.hp_bar_width
  L7_2 = L7_2 - 2
  L8_2 = L12_1
  L9_2 = A0_2.hp_dividers_contaner
  L10_2 = L7_2
  L11_2 = A3_2
  L12_2 = L6_2.stepWidthRounded
  L13_2 = A5_2
  L14_2 = A4_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
end

L5_1.fill_hp_dividers = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L3_2 = A0_2.get_render_scale
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.settings
  L4_2 = L4_2.count_hp_tick
  L5_2 = A0_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.unit_type
  L6_2 = L2_1.unit_type
  L6_2 = L6_2.hero
  L5_2 = L5_2 == L6_2
  if L5_2 then
    L6_2 = L1_1.settings
    L6_2 = L6_2.first_hp_tick
    if L6_2 then
      goto lbl_29
    end
  end
  L6_2 = L1_1.settings
  L6_2 = L6_2.first_titan_hp_tick
  ::lbl_29::
  L7_2 = L6_2 * L4_2
  L8_2 = L7_2 * L4_2
  L9_2 = L8_2 * L4_2
  L10_2 = L9_2 * L4_2
  if A1_2 > L10_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A1_2 / L4_2
    L11_2 = L11_2(L12_2)
    L12_2 = images
    L12_2 = L12_2.battle
    L12_2 = L12_2.fourth_bar_step
    L14_2 = A0_2
    L13_2 = A0_2.fill_hp_dividers
    L15_2 = A1_2
    L16_2 = L11_2
    L17_2 = L4_2
    L18_2 = L12_2
    L19_2 = L3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  elseif A1_2 < L7_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A1_2 / L6_2
    L11_2 = L11_2(L12_2)
    L12_2 = images
    L12_2 = L12_2.battle
    L12_2 = L12_2.first_bar_step
    L14_2 = A0_2
    L13_2 = A0_2.fill_hp_dividers
    L15_2 = A1_2
    L16_2 = L6_2
    L17_2 = L11_2
    L18_2 = L12_2
    L19_2 = L3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  elseif A1_2 < L8_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A1_2 / L7_2
    L11_2 = L11_2(L12_2)
    L12_2 = images
    L12_2 = L12_2.battle
    L12_2 = L12_2.second_bar_step
    L14_2 = A0_2
    L13_2 = A0_2.fill_hp_dividers
    L15_2 = A1_2
    L16_2 = L7_2
    L17_2 = L11_2
    L18_2 = L12_2
    L19_2 = L3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  elseif A1_2 < L9_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A1_2 / L8_2
    L11_2 = L11_2(L12_2)
    L12_2 = images
    L12_2 = L12_2.battle
    L12_2 = L12_2.third_bar_step
    L14_2 = A0_2
    L13_2 = A0_2.fill_hp_dividers
    L15_2 = A1_2
    L16_2 = L8_2
    L17_2 = L11_2
    L18_2 = L12_2
    L19_2 = L3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  elseif A1_2 < L10_2 then
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A1_2 / L9_2
    L11_2 = L11_2(L12_2)
    L12_2 = images
    L12_2 = L12_2.battle
    L12_2 = L12_2.fourth_bar_step
    L14_2 = A0_2
    L13_2 = A0_2.fill_hp_dividers
    L15_2 = A1_2
    L16_2 = L9_2
    L17_2 = L11_2
    L18_2 = L12_2
    L19_2 = L3_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  end
end

L5_1.create_hp_dividers = L14_1
L14_1 = {}
L15_1 = images
L15_1 = L15_1.battle
L15_1 = L15_1.hero_star
L16_1 = images
L16_1 = L16_1.battle
L16_1 = L16_1.hero_update_star
L17_1 = images
L17_1 = L17_1.battle
L17_1 = L17_1.hero_up_gold_star
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2
  L2_2 = A1_2.is_guild_boss
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.create_boss_hp_info
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = L3_1.hero_stars_in_level
  L3_2 = A1_2.stars
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.get_stars_level
  L4_2 = A1_2.stars
  L3_2 = L3_2(L4_2)
  L4_2 = L14_1[L3_2]
  if not L4_2 then
    L4_2 = L14_1[1]
  end
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2.base_hp_bar_width
  L6_2 = L6_2 * 0.7
  L5_2 = L5_2(L6_2)
  L6_2 = images
  L6_2 = L6_2.battle
  L6_2 = L6_2.bar_bg_r
  L6_2 = L6_2.Height
  L6_2 = L6_2 * 0.5
  L7_2 = L4_2.Height
  L7_2 = L7_2 * 0.5
  L6_2 = L6_2 + L7_2
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = L4_2.Width
  L8_2 = L5_2 - L8_2
  L8_2 = L8_2 / 4
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L4_2.Width
  L10_2 = L4_2.Width
  L11_2 = L2_2 - 1
  L11_2 = L11_2 * L7_2
  L10_2 = L10_2 + L11_2
  L9_2 = L9_2 - L10_2
  L9_2 = L9_2 / 2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = L2_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = Sandbox
    L13_2 = L13_2.Sprite
    L13_2 = L13_2()
    L13_2.Image = L4_2
    L14_2 = L6_1
    L15_2 = L8_2
    L16_2 = L6_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.Pos = L14_2
    L8_2 = L8_2 + L7_2
    L14_2 = A0_2._container
    L15_2 = L14_2
    L14_2 = L14_2.AddObject
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.TextBox
  L11_2 = L11_2()
  L12_2 = fonts
  L12_2 = L12_2.ng_main_8_ol
  L10_2.Font = L12_2
  L12_2 = Sandbox
  L12_2 = L12_2.FontAlign
  L12_2 = L12_2.ALIGN_CENTER
  L10_2.Align = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.TextDrawAttributes
  L10_2 = L10_2()
  L12_2 = L10_2
  L11_2 = L10_2.SetPassColor
  L13_2 = "Outline"
  L14_2 = Sandbox
  L14_2 = L14_2.Color
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0.75
  L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L12_2 = L10_2
  L11_2 = L10_2.SetPassColor
  L13_2 = "Shadow"
  L14_2 = Sandbox
  L14_2 = L14_2.Color
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0.75
  L14_2, L15_2, L16_2, L17_2, L18_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L9_2.DrawAttributes = L10_2
  L12_2 = A0_2
  L11_2 = A0_2.set_lable_text
  L13_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2)
  L9_2.Text = L11_2
  L11_2 = L9_2.Size
  L11_2 = L11_2.h
  L12_2 = L9_2.Width
  L13_2 = L6_1
  L14_2 = L12_2
  L15_2 = images
  L15_2 = L15_2.battle
  L15_2 = L15_2.bar_bg_r
  L15_2 = L15_2.Height
  L15_2 = -L15_2
  L15_2 = L15_2 / 2
  L15_2 = L15_2 - L11_2
  L15_2 = L15_2 - 1
  L13_2 = L13_2(L14_2, L15_2)
  L9_2.Pos = L13_2
  A0_2._lable = L9_2
  L14_2 = A0_2
  L13_2 = A0_2.update_relic
  L15_2 = A1_2
  L13_2(L14_2, L15_2)
  L13_2 = A0_2._container
  L14_2 = L13_2
  L13_2 = L13_2.AddObject
  L15_2 = L9_2
  L13_2(L14_2, L15_2)
end

L5_1.create_hp_info = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2._lable
  if L1_2 then
    L1_2 = A0_2._lable
    L1_2.Visible = false
  end
end

L5_1.hide_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.relics
  if L2_2 then
    L2_2 = {}
    L3_2 = ipairs
    L4_2 = A1_2.relics
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.deactivated
      if L8_2 then
        L2_2[L6_2] = "#ffffff"
      else
        L8_2 = L3_1.quality_to_color
        L9_2 = L7_2.def
        L9_2 = L9_2.quality
        L8_2 = L8_2(L9_2)
        L2_2[L6_2] = L8_2
      end
    end
    L3_2 = A0_2._lable
    L5_2 = A0_2
    L4_2 = A0_2.set_lable_text
    L6_2 = A1_2
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2.Text = L4_2
  end
end

L5_1.update_relic = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L3_1.rank_to_color
  L4_2 = A1_2.rank
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.rank_add
  L5_2 = A1_2.rank
  L4_2 = L4_2(L5_2)
  L5_2 = TRSTR
  L5_2 = L5_2["battle.unit_lvl_rank_format"]
  L6_2 = ""
  L8_2 = A1_2
  L7_2 = A1_2.is_sp_campaign_boss
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = TRSTR
    L5_2 = L8_2.boss_lb
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = A2_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L6_2
      L14_2 = L12_2
      L15_2 = TRSTR
      L15_2 = L15_2.relic_dot
      L6_2 = L13_2 .. L14_2 .. L15_2
    end
    L8_2 = L6_2
    L9_2 = " "
    L10_2 = "#ffffff"
    L11_2 = L5_2
    L6_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  else
    L6_2 = L5_2
  end
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = L6_2
  L11_2 = A1_2.level
  L9_2.level = L11_2
  L9_2.plus_rank = L4_2
  L9_2.color_rank = L3_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  return L8_2
end

L5_1.set_lable_text = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.TextBox
  L4_2 = L4_2()
  L5_2 = fonts
  L5_2 = L5_2.ng_main_8_ol
  L3_2.Font = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_CENTER
  L3_2.Align = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.TextDrawAttributes
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.SetPassColor
  L6_2 = "Outline"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L3_2
  L4_2 = L3_2.SetPassColor
  L6_2 = "Shadow"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.DrawAttributes = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.set_lable_text
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.Text = L4_2
  L4_2 = L2_2.Size
  L4_2 = L4_2.h
  L5_2 = L2_2.Width
  L6_2 = L6_1
  L7_2 = L5_2
  L8_2 = images
  L8_2 = L8_2.battle
  L8_2 = L8_2.bar_bg_r
  L8_2 = L8_2.Height
  L8_2 = -L8_2
  L8_2 = L8_2 / 2
  L8_2 = L8_2 - L4_2
  L8_2 = L8_2 - 1
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.Pos = L6_2
  A0_2._lable = L2_2
  L6_2 = A0_2._container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
end

L5_1.create_boss_hp_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._lable
  L4_2 = A0_2
  L3_2 = A0_2.set_lable_text
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Text = L3_2
end

L5_1.update_hp_info = L15_1
return L5_1
