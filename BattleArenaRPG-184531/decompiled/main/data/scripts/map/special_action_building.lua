local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.actions.special_actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = assert
  L4_2 = A1_2.category
  L3_2 = L3_2(L4_2)
  A0_2._action = L3_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = A0_2._action
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.can_take_reward
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L5_1.check_updated = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._action
  L1_2 = L3_1[L1_2]
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.end_at
    A0_2._next_update = L2_2
    L2_2 = A0_2._container
    L2_2.Visible = true
    L3_2 = A0_2
    L2_2 = A0_2.update_animation
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_updated
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.check_update_state
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.change_state
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    A0_2._next_update = nil
    L2_2 = A0_2._container
    L2_2.Visible = false
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
end

L5_1.update_visible_state = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._def
  L1_2 = L1_2.mirror
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.GetTransformModificator
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.GetTransformModificator
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.ScaleX
    L2_2 = -L2_2
    L1_2.ScaleX = L2_2
  end
end

L5_1.load_visual = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visible_state
  L1_2(L2_2)
end

L5_1.update_visual = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.change_state = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = A0_2.lbl
    if L3_2 then
      L3_2 = A0_2.lbl
      L5_2 = A0_2
      L4_2 = A0_2.get_name
      L6_2 = true
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.Text = L4_2
    end
    L3_2 = A0_2._next_update
    if L2_2 > L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_visible_state
      L3_2(L4_2)
    end
  end
end

L5_1.check_update_state = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ""
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = L2_1.instance
    L5_2 = L3_2
    L4_2 = L3_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2._next_update
    L5_2 = L5_2 - L4_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = L4_1.timediff_tostring
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L2_2 = L6_2
  end
  return L2_2
end

L5_1.get_name = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._action
  L1_2 = L3_1[L1_2]
  L3_2 = L1_2
  L2_2 = L1_2.on_click
  L2_2(L3_2)
end

L5_1.on_click = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L5_2 = A0_2._image
  L6_2 = L5_2.Width
  L7_2 = A1_2.y
  L7_2 = L7_2 - 20
  A1_2.y = L7_2
  A1_2.w = L6_2
end

L5_1.fix_selection_scale = L6_1
return L5_1
