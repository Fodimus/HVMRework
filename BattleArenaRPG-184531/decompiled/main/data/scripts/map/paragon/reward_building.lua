local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.game_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.paragon"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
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

L4_1._init = L5_1

function L5_1(A0_2)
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
    L1_2 = L1_2.on_free_reward_clicked
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._labels_container
  L2_2.Visible = A1_2
  L2_2 = A0_2._container
  L2_2.Visible = A1_2
end

L4_1.set_visible = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L1_2.Scale = 0.5
end

L4_1.load_visual = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.paragon
  L3_2 = A0_2
  L2_2 = A0_2.set_visible
  L5_2 = L1_2
  L4_2 = L1_2.is_started
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.hide_labels
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_popup
  L2_2(L3_2)
end

L4_1.update_visual = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lbl_bg
  L1_2.Visible = false
  L1_2 = A0_2.lbl
  L1_2.Visible = false
  L2_2 = A0_2
  L1_2 = A0_2.hide_sublabels
  L1_2(L2_2)
end

L4_1.hide_labels = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._popup
  if not L1_2 then
    return
  end
  L1_2 = A0_2._popup
  L1_2 = L1_2.done
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.mana
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.bg
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L1_2 = A0_2._popup
  L1_2 = L1_2.bg2
  L1_2 = L1_2.cm
  L1_2.Alpha = 0
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2._popup
    L1_2 = L1_2.done
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
    L1_2 = A0_2._popup
    L1_2 = L1_2.bg2
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
  else
    L1_2 = A0_2._popup
    L1_2 = L1_2.mana
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
    L1_2 = A0_2._popup
    L1_2 = L1_2.bg
    L1_2 = L1_2.cm
    L1_2.Alpha = 1
  end
end

L4_1.update_popup = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L6_2 = "mana"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L3_2._root = L4_2
  A0_2._popup = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Sandbox
    L8_2 = L8_2.Container
    L8_2 = L8_2()
    L9_2 = Sandbox
    L9_2 = L9_2.ColorizedSprite
    L9_2 = L9_2()
    L11_2 = A0_2
    L10_2 = A0_2.load_image
    L12_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.Image = L10_2
    L12_2 = L8_2
    L11_2 = L8_2.AddObject
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L12_2 = L8_2
    L11_2 = L8_2.GetColorModificator
    L11_2 = L11_2(L12_2)
    L11_2.Alpha = 0
    L12_2 = A0_2._popup
    L13_2 = {}
    L13_2.root = L8_2
    L13_2.cm = L11_2
    L13_2.img = L10_2
    L12_2[L7_2] = L13_2
    L12_2 = A0_2._popup
    L12_2 = L12_2._root
    L13_2 = L12_2
    L12_2 = L12_2.AddObject
    L14_2 = L8_2
    L12_2(L13_2, L14_2)
  end
  L3_2 = A0_2._popup
  L3_2 = L3_2._root
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L1_2.x
  L6_2 = L1_2.y
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L4_2 = A0_2._popup
  L4_2 = L4_2.bg
  L5_2 = L4_2.cm
  L5_2.Alpha = 1
  L5_2 = L4_2.img
  L5_2 = L5_2.Width
  A0_2._popup_width = L5_2
  L5_2 = L4_2.img
  L5_2 = L5_2.Height
  A0_2._popup_height = L5_2
  L5_2 = A0_2._labels_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2._popup
  L7_2 = L7_2._root
  L5_2(L6_2, L7_2)
end

L4_1.show_popup = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = ""
  return L2_2
end

L4_1.get_name = L5_1

function L5_1(A0_2, A1_2)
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

L4_1.check_over_popup = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.paragon
  L2_2 = L1_2
  L1_2 = L1_2.have_free_reward
  return L1_2(L2_2)
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2)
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
  L3_2 = L4_1.baseclass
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

L4_1.check_touch = L5_1

function L5_1(A0_2)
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

L4_1.get_drop_pos = L5_1
return L4_1
