local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.game_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.paragon"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._labels_container = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._labels_container
  L1_2(L2_2, L3_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._labels_container
  L2_2.Visible = A1_2
  L2_2 = A0_2._container
  L2_2.Visible = A1_2
end

L5_1.set_visible = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2 == "active"
  return L1_2
end

L5_1.is_active = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  else
    L1_2 = A0_2.map
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_opponent_clicked
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L5_1.on_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2.Scale = 0.5
end

L5_1.load_visual = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_labels
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_visible
  L3_2 = A0_2._state
  if L3_2 then
    L3_2 = A0_2._state
    L3_2 = L3_2 ~= "none"
  end
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._state
  if L1_2 ~= "none" then
    L2_2 = A0_2
    L1_2 = A0_2.show_popup
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_popup
    L1_2(L2_2)
  else
    L1_2 = A0_2._popup
    if L1_2 then
      L1_2 = A0_2._popup
      L1_2 = L1_2._root
      L2_2 = L1_2
      L1_2 = L1_2.GetColorModificator
      L1_2 = L1_2(L2_2)
      L1_2.Alpha = 0
    end
  end
end

L5_1.update_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lbl_bg
  L1_2.Visible = false
  L1_2 = A0_2.lbl
  L1_2.Visible = false
  L2_2 = A0_2
  L1_2 = A0_2.hide_sublabels
  L1_2(L2_2)
end

L5_1.hide_labels = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._popup
  if not L1_2 then
    return
  end
  L1_2 = A0_2._popup
  L1_2 = L1_2.done
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.common
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.rare
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.lock
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.bg2
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.bg
  L1_2 = L1_2.cm
  L1_2.Alpha = 1
  L1_2 = A0_2._state
  if L1_2 == "completed" then
    L1_2 = A0_2._popup
    L1_2 = L1_2.bg
    L1_2 = L1_2.cm
    L1_2.Alpha = 0
    L1_2 = A0_2._popup
    L1_2 = L1_2.bg2
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
    L1_2 = A0_2._popup
    L1_2 = L1_2.done
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
  else
    L1_2 = A0_2._state
    if L1_2 == "active" then
      L1_2 = A0_2.opponent_type
      L2_2 = L2_1.paragon_opponent_type
      L2_2 = L2_2.rare
      if L1_2 == L2_2 then
        L1_2 = A0_2._popup
        L1_2 = L1_2.rare
        L1_2 = L1_2.cm
        L1_2.Alpha = 1
        L1_2 = L1_1.instance
        L2_2 = L1_2.model
        L2_2 = L2_2.paragon
        L3_2 = L2_2
        L2_2 = L2_2.can_attack_rare_opponent
        L4_2 = L1_2
        L6_2 = L1_2
        L5_2 = L1_2.server_time
        L5_2, L6_2 = L5_2(L6_2)
        L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
        if not L2_2 then
          L3_2 = A0_2._popup
          L3_2 = L3_2.lock
          L3_2 = L3_2.cm
          L3_2.Alpha = 1
        end
      else
        L1_2 = A0_2.opponent_type
        L2_2 = L2_1.paragon_opponent_type
        L2_2 = L2_2.common
        if L1_2 == L2_2 then
          L1_2 = A0_2._popup
          L1_2 = L1_2.common
          L1_2 = L1_2.cm
          L1_2.Alpha = 1
        end
      end
    end
  end
end

L5_1.update_popup = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._popup
  if L1_2 then
    L1_2 = A0_2._popup
    L1_2 = L1_2._root
    L2_2 = L1_2
    L1_2 = L1_2.GetColorModificator
    L1_2 = L1_2(L2_2)
    L1_2.Alpha = 1
    return
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.origin
  L2_2 = {}
  L3_2 = "bg"
  L4_2 = "bg2"
  L5_2 = "done"
  L6_2 = "common"
  L7_2 = "rare"
  L8_2 = "lock"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L3_2._root = L4_2
  A0_2._popup = L3_2
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Sandbox
    L10_2 = L10_2.Container
    L10_2 = L10_2()
    L11_2 = Sandbox
    L11_2 = L11_2.ColorizedSprite
    L11_2 = L11_2()
    L13_2 = A0_2
    L12_2 = A0_2.load_image
    L14_2 = L9_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.Image = L12_2
    L14_2 = L10_2
    L13_2 = L10_2.AddObject
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
    L14_2 = L10_2
    L13_2 = L10_2.GetColorModificator
    L13_2 = L13_2(L14_2)
    L13_2.Alpha = 0
    L14_2 = A0_2._popup
    L15_2 = {}
    L15_2.root = L10_2
    L15_2.cm = L13_2
    L15_2.img = L12_2
    L14_2[L9_2] = L15_2
    L14_2 = A0_2._popup
    L14_2 = L14_2._root
    L15_2 = L14_2
    L14_2 = L14_2.AddObject
    L16_2 = L10_2
    L14_2(L15_2, L16_2)
  end
  L5_2 = A0_2._popup
  L5_2 = L5_2._root
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = L1_2.x
  L8_2 = L1_2.y
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Translate = L6_2
  L6_2 = A0_2._popup
  L6_2 = L6_2.bg
  L7_2 = L6_2.cm
  L7_2.Alpha = 1
  L7_2 = L6_2.img
  L7_2 = L7_2.Width
  A0_2._popup_width = L7_2
  L7_2 = L6_2.img
  L7_2 = L7_2.Height
  A0_2._popup_height = L7_2
  L7_2 = A0_2._popup
  L7_2 = L7_2.lock
  L8_2 = L7_2.root
  L9_2 = L8_2
  L8_2 = L8_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = 117
  L11_2 = -28
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.Translate = L9_2
  L9_2 = A0_2._labels_container
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = A0_2._popup
  L11_2 = L11_2._root
  L9_2(L10_2, L11_2)
end

L5_1.show_popup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.x
  if L2_2 < 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2.x
  L3_2 = A0_2._popup_width
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2.y
  if L2_2 < 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2.y
  L3_2 = A0_2._popup_height
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L5_1.check_over_popup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._label
  A0_2._label = nil
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.check_touch
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._label = L2_2
  if L3_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = A1_2.x
  L6_2 = A1_2.y
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._popup
  if L5_2 then
    L5_2 = A0_2._popup
    L5_2 = L5_2._root
    L6_2 = L5_2
    L5_2 = L5_2.GlobalToLocal
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.check_over_popup
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L5_2 = false
  L6_2 = A0_2._skeleton
  if L6_2 then
    L6_2 = A0_2._skeleton
    L6_2 = L6_2.container
    L7_2 = L6_2
    L6_2 = L6_2.GlobalToLocal
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.object
    L8_2 = L7_2
    L7_2 = L7_2.CheckHitLocal
    L9_2 = L6_2
    L10_2 = application
    L10_2 = L10_2.resources
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L7_2
  end
  return L5_2
end

L5_1.check_touch = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._popup
  if L1_2 then
    L1_2 = A0_2._popup
    L1_2 = L1_2._root
    L2_2 = L1_2
    L1_2 = L1_2.LocalToGlobal
    L3_2 = {}
    L4_2 = 70
    L5_2 = 75
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    return L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2._labels_container
  L2_2 = L1_2
  L1_2 = L1_2.LocalToGlobal
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  return L1_2(L2_2, L3_2)
end

L5_1.get_drop_pos = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = ""
  return L2_2
end

L5_1.get_name = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.paragon
  L3_2 = L1_2
  L2_2 = L1_2.get_opponent
  L4_2 = A0_2._def
  L4_2 = L4_2.opponent_id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.opponent_model = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2 = L2_2(L3_2)
  A0_2._state = L2_2
  L2_2 = A0_2.opponent_model
  L2_2 = L2_2.opponent_type
  A0_2.opponent_type = L2_2
end

L5_1.attach_opponent = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2 = L1_2(L2_2)
  A0_2._state = L1_2
  L1_2 = A0_2.opponent_model
  L1_2 = L1_2.opponent_type
  A0_2.opponent_type = L1_2
end

L5_1.update_opponent = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.opponent_model
  L1_2 = L1_2.completed
  if L1_2 == 1 then
    L1_2 = "completed"
    return L1_2
  else
    L1_2 = L4_1.get_opponent
    L2_2 = L1_1.instance
    L3_2 = A0_2._def
    L3_2 = L3_2.opponent_id
    L1_2, L2_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L3_2 = "active"
      return L3_2
    end
  end
  L1_2 = "none"
  return L1_2
end

L5_1.update_state = L6_1
return L5_1
