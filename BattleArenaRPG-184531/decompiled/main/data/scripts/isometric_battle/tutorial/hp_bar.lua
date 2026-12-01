local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.widgets.power_popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.widgets.battle_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.minigame_tower.minigame_tower_hp_bar"
L3_1 = L3_1(L4_1)
L4_1 = Sandbox
L4_1 = L4_1.Vector2f
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._unit = A2_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 13
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L4_2 = {}
  L5_2 = 68
  L6_2 = 50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_render_scale
  L4_2 = L4_2(L5_2)
  L3_2.scale = L4_2
  L4_2 = fonts
  L4_2 = L4_2.main_10_ol
  L3_2.font = L4_2
  L4_2 = A1_2.is_player
  L3_2.is_player = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._power_popup = L2_2
  L2_2 = L2_1
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L4_2 = {}
  L5_2 = 80
  L6_2 = 80
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_render_scale
  L4_2 = L4_2(L5_2)
  L3_2.scale = L4_2
  L4_2 = fonts
  L4_2 = L4_2.ng_main_17_ol
  L3_2.font = L4_2
  L3_2.is_player = false
  L2_2 = L2_2(L3_2)
  A0_2._battle_popup = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._power_popup
  L4_2 = L4_2._root
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._battle_popup
  L4_2 = L4_2._root
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._battle_popup
  L2_2 = L2_2._root
  L2_2.Visible = false
  L3_2 = A0_2
  L2_2 = A0_2.create_hp_info
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.create = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.create_text_label
  L4_2 = A1_2.is_boss
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_lable_text
  L5_2 = A1_2.hp
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Text = L3_2
  L3_2 = L4_1
  L4_2 = 0
  L5_2 = -10
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Pos = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.FontAlign
  L3_2 = L3_2.ALIGN_CENTER
  L2_2.Align = L3_2
  A0_2._lable = L2_2
end

L5_1.create_hp_info = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 0.45
  return L1_2
end

L5_1.get_render_scale = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._lable
  L5_2 = A0_2
  L4_2 = A0_2.set_lable_text
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Text = L4_2
end

L5_1.update_hp_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.with_plus
  if L2_2 then
    L2_2 = "+"
    L3_2 = A1_2
    L2_2 = L2_2 .. L3_2
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = A1_2
  ::lbl_10::
  return L2_2
end

L5_1.set_lable_text = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_render_scale
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._position
  L5_2 = A1_2.x
  if A2_2 then
    L6_2 = A2_2.x
    if L6_2 then
      goto lbl_11
    end
  end
  L6_2 = 0
  ::lbl_11::
  L5_2 = L5_2 + L6_2
  L4_2.x = L5_2
  L4_2 = A0_2._position
  L5_2 = A1_2.y
  if A2_2 then
    L6_2 = A2_2.y
    L6_2 = L6_2 - 10
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = -10
  ::lbl_22::
  L5_2 = L5_2 + L6_2
  L4_2.y = L5_2
  L4_2 = A0_2._position
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2._position
  L6_2 = L6_2.x
  L6_2 = L6_2 * L3_2
  L6_2 = L6_2 + 0.5
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 / L3_2
  L4_2.x = L5_2
  L4_2 = A0_2._transform
  L5_2 = A0_2._position
  L4_2.Translate = L5_2
end

L5_1.update_pos = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._unit
  L2_2 = L2_2._hp_animation
  if L2_2 then
    L3_2 = L2_2.length
    L4_2 = L2_2.time
    L4_2 = L4_2 + A1_2
    if L3_2 <= L4_2 then
      L4_2 = L3_2
    end
    L2_2.time = L4_2
    L5_2 = math
    L5_2 = L5_2.floor
    L6_2 = L2_2.diff
    L6_2 = L6_2 * L4_2
    L6_2 = L6_2 / L3_2
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_hp_info
    L8_2 = L2_2.start_value
    L8_2 = L8_2 + L5_2
    L9_2 = L2_2.with_plus
    L6_2(L7_2, L8_2, L9_2)
    if L3_2 <= L4_2 then
      L6_2 = A0_2._unit
      L6_2._hp_animation = nil
      L6_2 = A0_2._unit
      L6_2 = L6_2.model
      if L6_2 then
        L6_2 = A0_2._unit
        L6_2 = L6_2.model
        L7_2 = L6_2
        L6_2 = L6_2.is_alive
        L6_2 = L6_2(L7_2)
        if not L6_2 then
          L6_2 = A0_2._container
          L6_2.Visible = false
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_pos
  L5_2 = {}
  L6_2 = A0_2._unit
  L6_2 = L6_2.pos_transform
  L6_2 = L6_2.TranslateX
  L5_2.x = L6_2
  L6_2 = A0_2._unit
  L6_2 = L6_2.pos_transform
  L6_2 = L6_2.TranslateY
  L5_2.y = L6_2
  L6_2 = A0_2._unit
  L7_2 = L6_2
  L6_2 = L6_2.get_hp_pos
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_alpha
  L5_2 = A0_2._unit
  L5_2 = L5_2.root
  L5_2 = L5_2.Alpha
  L3_2(L4_2, L5_2)
end

L5_1.do_update = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.put_to_scene
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = 1
  end
  L4_2 = A0_2._transform
  L4_2 = L4_2.ScaleX
  if L4_2 < 0 then
    L4_2 = A0_2._transform
    L4_2.ScaleY = L3_2
    L4_2 = A0_2._transform
    L5_2 = -L3_2
    L4_2.ScaleX = L5_2
  else
    L4_2 = A0_2._transform
    L4_2.Scale = L3_2
  end
end

L5_1.put_to_scene = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2.Visible = true
end

L5_1.show = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2.Visible = false
end

L5_1.hide = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.update_hp = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._battle_popup
  if L1_2 then
    L1_2 = A0_2._battle_popup
    L1_2 = L1_2._root
    L1_2 = L1_2.Visible
    if L1_2 then
      L1_2 = A0_2._battle_popup
      L1_2 = L1_2._root
      L1_2.Visible = false
    end
  end
end

L5_1.dead = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._unit
  L1_2 = L1_2.model
  if L1_2 then
    L1_2 = A0_2._unit
    L1_2 = L1_2.model
    L2_2 = L1_2
    L1_2 = L1_2.is_player
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2._container
      L1_2.Visible = false
    else
      L1_2 = A0_2._container
      L1_2.Visible = true
      L1_2 = A0_2._power_popup
      L1_2 = L1_2._root
      L1_2.Visible = false
      L1_2 = A0_2._battle_popup
      L1_2 = L1_2._root
      L1_2.Visible = true
    end
  end
end

L5_1.show_battle_popup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._power_popup
  if L2_2 then
    L2_2 = A0_2._power_popup
    L3_2 = L2_2
    L2_2 = L2_2.set_size
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.set_size = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    A1_2 = ""
  end
  L2_2 = A0_2._lable
  L2_2 = L2_2.Text
  L3_2 = MyGUI
  L3_2 = L3_2.LanguageManager
  L3_2 = L3_2.getOnlyText
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._lable
  L5_2 = A1_2
  L6_2 = L3_2
  L5_2 = L5_2 .. L6_2
  L4_2.Text = L5_2
end

L5_1.set_color = L6_1
return L5_1
