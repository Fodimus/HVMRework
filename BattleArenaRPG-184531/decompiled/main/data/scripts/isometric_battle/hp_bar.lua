local L0_99613, L8_99621, L9_99622 = require, "utils.common", nil
L0_99613 = L0_99613(L8_99621)
L8_99621 = require
L9_99622 = "model.defs"
L8_99621 = L8_99621(L9_99622)
L9_99622 = require
local L9_99622, L3_99616 = L9_99622("model.constants"), "model.constants"
L3_99616 = require
local L3_99616, L4_99617 = L3_99616("client.utils"), "client.utils"
L4_99617 = require
local L4_99617, L5_99618 = L4_99617("battle.hp_bar"), "battle.hp_bar"
L5_99618 = 44
local L6_99619 = L0_99613.class, L4_99617
local L6_99619, L7_99620 = L6_99619(L4_99617), L4_99617
L7_99620 = Sandbox
L7_99620 = L7_99620.Vector2f

function L6_99619._init(A0_99623, A1_99624, A2_99625)
  local L3_99626 = L6_99619.baseclass._init, A0_99623
  local L4_99627 = A0_99623, A1_99624
  local L5_99628 = A1_99624, A2_99625
  L3_99626(L4_99627, L5_99628, A2_99625)
  local L6_99629 = A2_99625
  L3_99626 = L1_99614.depths_chaos_battle_settings
  L3_99626 = L3_99626.time_hp_visible
  A0_99623._hp_visible_time = L3_99626
  L3_99626 = L1_99614.depths_chaos_battle_settings
  L3_99626 = L3_99626.time_hp_fade
  L3_99626 = L3_99626 or 0.5
  A0_99623._hp_fade_time = L3_99626
end

function L6_99619.update_hp(A0_99630, A1_99631, A2_99632)
  if (A0_99630._hp_target ~= A1_99631 and A0_99630._hp_percent ~= A1_99631 or A0_99630._need_show_hp) and not A0_99630._is_dead and not A0_99630.unit.model:get_hp_bar_force_hide() then
    A0_99630._need_show_hp = nil
    A0_99630._hp_target = A1_99631
    A0_99630._container.Visible = true
    A0_99630._timer = A0_99630._hp_visible_time
    A0_99630._color.Alpha = 1
    A0_99630._hp_update_speed = (A1_99631 - A0_99630._hp_percent) * (1 - (0.4 - 0.9) / 0.4 / (1 - 0.4)) / A0_99630._timer
    A0_99630._hp_update_boost = 2 * (A1_99631 - A0_99630._hp_percent) * (0.4 - 0.9) / 0.4 / (1 - 0.4) / A0_99630._timer / A0_99630._timer
    if math.abs(A0_99630._hp_update_speed) < L8_99621 then
      A0_99630._hp_update_speed = A0_99630._hp_update_speed / math.abs(A0_99630._hp_update_speed) * L8_99621
      A0_99630._hp_update_boost = 0
    end
  else
    A0_99630._timer = not A0_99630._timer and A0_99630.unit.model:get_hp_bar_force_hide() and A0_99630._hp_fade_time
    if A0_99630._timer then
      A0_99630._timer = A0_99630._timer - A2_99632
      A0_99630._hp_update_speed = A0_99630._hp_update_speed + A0_99630._hp_update_boost * A2_99632
      if math.abs(A0_99630._hp_update_speed) < L8_99621 then
        A0_99630._hp_update_speed = A0_99630._hp_update_speed / math.abs(A0_99630._hp_update_speed) * L8_99621
        A0_99630._hp_update_boost = 0
      end
      if A0_99630._hp_target < A0_99630._hp_percent then
        A0_99630._hp_percent = math.max(A0_99630._hp_target, A0_99630._hp_percent + A0_99630._hp_update_speed * A2_99632 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5)
      elseif A0_99630._hp_target > A0_99630._hp_percent then
        A0_99630._hp_percent = math.min(A0_99630._hp_target, A0_99630._hp_percent + A0_99630._hp_update_speed * A2_99632 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5)
      end
      if A0_99630._timer < A0_99630._hp_fade_time and (not A0_99630.unit.model:get_hp_bar_visible() or A0_99630._is_dead) then
        A0_99630._color.Alpha = A0_99630._timer / A0_99630._hp_fade_time
      end
      if A0_99630._timer < 0 then
        A0_99630._timer = nil
        local L7_99637 = A0_99630._hp_percent + A0_99630._hp_update_speed * A2_99632 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5 + A0_99630._hp_update_boost * A2_99632 * A2_99632 * 0.5, A0_99630._hp_update_speed, A0_99630._container, A0_99630.unit.model:get_hp_bar_visible()
        A0_99630._container.Visible = A0_99630.unit.model:get_hp_bar_visible() and not A0_99630._is_dead
      end
    end
  end
  L7_99637 = A0_99630.update_visual
  L7_99637(A0_99630)
  local L4_99634 = A0_99630
end

function L6_99619.dead(A0_99638)
  L6_99619.baseclass.dead(A0_99638)
  A0_99638:hide_info()
  local L2_99639 = A0_99638.hide_info
end

function L6_99619.create_hp_info(A0_99640, A1_99641)
  local L2_99642
  L2_99642 = A0_99640._lable
  if not L2_99642 then
    L2_99642 = L0_99613.new({
      Sandbox.TextBox(),
      Font = fonts.ng_main_8_ol,
      Align = Sandbox.FontAlign.ALIGN_CENTER
    })
    local L8_99648 = Sandbox.TextDrawAttributes(), Sandbox.TextDrawAttributes().SetPassColor, Sandbox.TextDrawAttributes(), "Shadow", Sandbox.Color, 0, 0
    local L9_99649 = Sandbox.TextDrawAttributes().SetPassColor, Sandbox.TextDrawAttributes(), "Shadow", Sandbox.Color, 0, 0, 0
    local L10_99650 = Sandbox.TextDrawAttributes(), "Shadow", Sandbox.Color, 0, 0, 0, 0.75
    local L11_99651 = "Shadow"
    L9_99649(L10_99650, L11_99651, Sandbox.Color(0, 0, 0, 0.75))
    L2_99642.DrawAttributes = L8_99648
  end
  L9_99649 = A0_99640
  L8_99648 = A0_99640.set_lable_text
  L10_99650 = A1_99641
  L8_99648 = L8_99648(L9_99649, L10_99650)
  L2_99642.Text = L8_99648
  L8_99648 = L2_99642.Size
  L8_99648 = L8_99648.h
  L9_99649 = L2_99642.Width
  L10_99650 = L7_99620
  L11_99651 = L9_99649
  L10_99650 = L10_99650(L11_99651, -images.battle.bar_bg.Height / 2 - L8_99648)
  L2_99642.Pos = L10_99650
  A0_99640._lable = L2_99642
  L10_99650 = A0_99640._container
  L11_99651 = L10_99650
  L10_99650 = L10_99650.AddObject
  L10_99650(L11_99651, L2_99642)
  local L7_99647 = L2_99642
end

return L6_99619
