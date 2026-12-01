local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.hp_bar"
L2_1 = L2_1(L3_1)
L3_1 = 60
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L5_1 = Sandbox
L5_1 = L5_1.Vector2f

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 then
    L3_2 = "#00DC00"
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = "#F91600"
  ::lbl_7::
  A0_2._is_player = A1_2
  A0_2.unit = A2_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  A0_2._container = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  A0_2._transform = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.GetColorModificator
  L4_2 = L4_2(L5_2)
  A0_2._color = L4_2
  L4_2 = L1_1.settings
  L4_2 = L4_2.time_hp_visible
  if not L4_2 then
    L4_2 = 1
  end
  A0_2._hp_visible_time = L4_2
  L4_2 = L1_1.settings
  L4_2 = L4_2.time_hp_fade
  if not L4_2 then
    L4_2 = 0.5
  end
  A0_2._hp_fade_time = L4_2
  A0_2._hp_percent = 0.99
  A0_2._hp_target = 0.99
  A0_2._hp_update_speed = 0.5
  A0_2._hp_update_boost = 0
  A0_2._hp_percent = 0.99
  A0_2._hp_update_speed = 0.5
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.SpriteBox
  L6_2 = L6_2()
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_bg_r
  L5_2.Image = L7_2
  L7_2 = L5_1
  L8_2 = L3_1
  L8_2 = -L8_2
  L8_2 = L8_2 * 0.5
  L9_2 = images
  L9_2 = L9_2.battle
  L9_2 = L9_2.bar_bg_r
  L9_2 = L9_2.Height
  L9_2 = -L9_2
  L9_2 = L9_2 * 0.5
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.Pos = L7_2
  L7_2 = {}
  L8_2 = L3_1
  L9_2 = images
  L9_2 = L9_2.battle
  L9_2 = L9_2.bar_bg_r
  L9_2 = L9_2.Height
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Size = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2._bg = L4_2
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = battle
  L6_2 = L6_2.HPBar
  L6_2 = L6_2()
  L5_2.color1 = L3_2
  L7_2 = L5_1
  L8_2 = L3_1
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
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.SpriteBox
  L6_2 = L6_2()
  L7_2 = images
  L7_2 = L7_2.battle
  L7_2 = L7_2.bar_fg_overlay
  L5_2.Image = L7_2
  L7_2 = L5_1
  L8_2 = L3_1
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
  L4_2 = L3_1
  A0_2.hp_bar_width = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L4_2 = L4_2()
  A0_2._position = L4_2
end

L4_1._init = L6_1
L6_1 = 0.3

function L7_1(A0_2, A1_2, A2_2)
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
      L6_2 = L6_1
      if L5_2 < L6_2 then
        L5_2 = A0_2._hp_update_speed
        L6_2 = math
        L6_2 = L6_2.abs
        L7_2 = A0_2._hp_update_speed
        L6_2 = L6_2(L7_2)
        L5_2 = L5_2 / L6_2
        L6_2 = L6_1
        L5_2 = L5_2 * L6_2
        A0_2._hp_update_speed = L5_2
        A0_2._hp_update_boost = 0
      end
  end
  else
    L3_2 = A0_2._timer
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
      L5_2 = L6_1
      if L4_2 < L5_2 then
        L4_2 = A0_2._hp_update_speed
        L5_2 = math
        L5_2 = L5_2.abs
        L6_2 = A0_2._hp_update_speed
        L5_2 = L5_2(L6_2)
        L4_2 = L4_2 / L5_2
        L5_2 = L6_1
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
      L4_2 = A0_2._timer
      L5_2 = A0_2._hp_fade_time
      if L4_2 < L5_2 then
        L4_2 = A0_2._is_dead
        if L4_2 then
          L4_2 = A0_2._color
          L5_2 = A0_2._timer
          L6_2 = A0_2._hp_fade_time
          L5_2 = L5_2 / L6_2
          L4_2.Alpha = L5_2
        end
      end
      L4_2 = A0_2._timer
      if L4_2 < 0 then
        A0_2._timer = nil
        L4_2 = A0_2._container
        L5_2 = A0_2._is_dead
        L5_2 = not L5_2
        L4_2.Visible = L5_2
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_visual
  L3_2(L4_2)
end

L4_1.update_hp = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._is_dead
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.force_show
  L1_2(L2_2)
  L1_2 = A0_2._color
  L1_2.Alpha = 1
end

L4_1.show = L7_1

function L7_1(A0_2, A1_2)
end

L4_1.create_hp_info = L7_1

function L7_1(A0_2, A1_2)
end

L4_1.update_relic = L7_1

function L7_1(A0_2, A1_2)
end

L4_1.update_hp_info = L7_1
return L4_1
