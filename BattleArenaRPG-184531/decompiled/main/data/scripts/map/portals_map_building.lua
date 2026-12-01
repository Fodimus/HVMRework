local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "map.islands_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L3_1
L9_1 = L9_1(L10_1)
L10_1 = "#888888"
L11_1 = "#ffffff"

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.special_stages
  L3_2 = L1_2
  L2_2 = L1_2.is_available
  L4_2 = A0_2._def
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.is_available = L2_2
  L2_2 = A0_2.is_available
  if not L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    A0_2._labels_container = L2_2
    L2_2 = A0_2._labels_container
    L2_2.Order = 1000
    L2_2 = A0_2._container
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = A0_2._labels_container
    L2_2(L3_2, L4_2)
  end
end

L9_1._init = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_unlocked
  return L1_2
end

L9_1.is_unlocked = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["exercises.closed"]
  return L1_2
end

L9_1.get_days_string = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  L1_2 = L1_2.id
  return L1_2
end

L9_1.get_stage_id = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.on_stage_selected
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L9_1.on_click = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L9_1.get_order = L12_1
L12_1 = require
L13_1 = "utils.animation"
L12_1 = L12_1(L13_1)

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.update_visual_state
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.ready_check
  if not L1_2 then
    L1_2 = images
    L1_2 = L1_2.icons
    L1_2 = L1_2.check_icon
    L2_2 = L0_1.new
    L3_2 = {}
    L4_2 = Sandbox
    L4_2 = L4_2.Sprite
    L4_2 = L4_2()
    L3_2.Image = L1_2
    L5_2 = {}
    L6_2 = L1_2.Width
    L6_2 = -L6_2
    L6_2 = L6_2 / 2
    L7_2 = L1_2.Height
    L7_2 = -L7_2
    L7_2 = L7_2 + 20
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2.Pos = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.lock_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    A0_2.ready_check = L2_2
  end
  L1_2 = A0_2.wait_counter
  if not L1_2 then
    L1_2 = images
    L1_2 = L1_2.icons
    L1_2 = L1_2.clock_icon
    L2_2 = L0_1.new
    L3_2 = {}
    L4_2 = Sandbox
    L4_2 = L4_2.Sprite
    L4_2 = L4_2()
    L3_2.Image = L1_2
    L5_2 = {}
    L6_2 = L1_2.Width
    L6_2 = -L6_2
    L6_2 = L6_2 / 2
    L7_2 = L1_2.Height
    L7_2 = -L7_2
    L7_2 = L7_2 + 25
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2.Pos = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.lock_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    A0_2.wait_counter = L2_2
  end
  L1_2 = A0_2.fire_flag
  if not L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    L3_2 = L1_2
    L2_2 = L1_2.GetTransformModificator
    L2_2 = L2_2(L3_2)
    L3_2 = {}
    L4_2 = A0_2._def
    L4_2 = L4_2.origin
    L4_2 = L4_2.x
    L5_2 = A0_2._def
    L5_2 = L5_2.origin
    L5_2 = L5_2.y
    L5_2 = L5_2 - 40
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.Translate = L3_2
    L2_2 = L12_1.play_skeleton_animation
    L3_2 = {}
    L3_2.skelet = "/images/scenes/spaceport/flag.nxa"
    L3_2.scale = 1
    L3_2.mix = 0
    L3_2.container = L1_2
    L4_2 = A0_2.map
    L4_2 = L4_2.thread
    L3_2.thread = L4_2
    L3_2.dnt_remove = true
    L4_2 = {}
    L5_2 = "Loop"
    L4_2[1] = L5_2
    L3_2.play = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._labels_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L1_2
    L3_2(L4_2, L5_2)
    A0_2.fire_flag = L1_2
  end
  L1_2 = A0_2.lock_image
  L2_2 = A0_2.is_available
  L2_2 = not L2_2
  L1_2.Visible = L2_2
  L1_2 = A0_2.ready_check
  L2_2 = A0_2.is_available
  if L2_2 then
    L2_2 = A0_2.cause
    L2_2 = L2_2.type
    L2_2 = L2_2 == "no_chances"
  end
  L1_2.Visible = L2_2
  L1_2 = A0_2.wait_counter
  L2_2 = A0_2.is_available
  if L2_2 then
    L2_2 = A0_2.cause
    L2_2 = L2_2.type
    L2_2 = L2_2 == "day"
  end
  L1_2.Visible = L2_2
  L1_2 = A0_2.fire_flag
  L2_2 = A0_2.is_available
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_unlocked
    L2_2 = L2_2(L3_2)
  end
  L1_2.Visible = L2_2
end

L9_1.update_visual_state = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.lock_container
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_availability
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visual_state
  L1_2(L2_2)
  L1_2 = A0_2.is_available
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_sub_label
    L1_2(L2_2)
  end
end

L9_1.update_visual = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.is_available
    if L1_2 then
      L1_2 = A0_2.cause
      L1_2 = L1_2.type
      L1_2 = L1_2 == "no_chances"
    end
  end
  return L1_2
end

L9_1.get_show_image = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.special_stages
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = L1_2
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_available
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  A0_2.is_available = L4_2
  L6_2 = {}
  L6_2.type = ""
  L6_2.val = nil
  A0_2.cause = L6_2
  if L3_2 then
    L6_2 = L1_1.exercises
    L6_2 = L6_2.by_id
    L7_2 = A0_2._def
    L7_2 = L7_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L4_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.special_stages
    L8_2 = L7_2
    L7_2 = L7_2.get_day_starts
    L9_2 = L1_2
    L10_2 = A0_2._def
    L10_2 = L10_2.id
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L8_2 - L7_2
    if L9_2 <= 0 then
      A0_2._is_unlocked = false
      L10_2 = {}
      L10_2.type = "no_chances"
      L10_2.val = nil
      A0_2.cause = L10_2
    else
      A0_2._is_unlocked = true
      L10_2 = A0_2.cause
      L11_2 = {}
      L11_2.type = ""
      L11_2.val = nil
      L10_2.type = L11_2
    end
  elseif L4_2 then
    A0_2._is_unlocked = false
    L6_2 = {}
    L6_2.type = "day"
    L8_2 = A0_2
    L7_2 = A0_2.get_days_string
    L7_2 = L7_2(L8_2)
    L6_2.val = L7_2
    A0_2.cause = L6_2
  elseif L5_2 then
    A0_2._is_unlocked = false
    L6_2 = {}
    L6_2.type = "lvl"
    L6_2.val = L5_2
    A0_2.cause = L6_2
  else
    A0_2._is_unlocked = false
    L6_2 = {}
    L6_2.type = ""
    L6_2.val = nil
    A0_2.cause = L6_2
  end
end

L9_1.update_availability = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._def
  L2_2 = L2_2.id
  L3_2 = TRSTR
  L4_2 = "exercise."
  L5_2 = L2_2
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L9_1.get_name = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.add_label
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.is_available
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_sub_label
    L1_2(L2_2)
  end
end

L9_1.add_label = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._def
  L1_2 = L1_2.id
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.exercises
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.special_stages
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L7_2 = L2_2
  L8_2 = A0_2._def
  L8_2 = L8_2.id
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ""
  if L5_2 then
    L8_2 = L4_2
    L7_2 = L4_2.get_day_starts
    L9_2 = L2_2
    L10_2 = L1_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L8_2 - L7_2
    L11_2 = A0_2
    L10_2 = A0_2.set_notification
    L13_2 = L4_2
    L12_2 = L4_2.today_started
    L14_2 = L2_2
    L15_2 = L1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L12_2 = not L12_2
    L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.enable_action_notification
    L10_2(L11_2)
    if 0 < L9_2 then
      L10_2 = L3_2.daily_limit
      L10_2 = L8_2 > L10_2
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2["exercises.chances"]
      if L10_2 then
        L14_2 = "#67EF54"
        L15_2 = L9_2
        L14_2 = L14_2 .. L15_2
        if L14_2 then
          goto lbl_53
        end
      end
      L14_2 = L9_2
      ::lbl_53::
      L12_2.left = L14_2
      L12_2.max = L8_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L6_2 = L11_2
    else
      L10_2 = TRSTR
      L6_2 = L10_2["exercises.complete"]
    end
  else
    L8_2 = A0_2
    L7_2 = A0_2.set_notification
    L9_2 = false
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_days_string
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.set_sublabels
  L9_2 = {}
  L10_2 = L6_2
  L9_2[1] = L10_2
  L7_2(L8_2, L9_2)
end

L9_1.update_sub_label = L13_1
return L9_1
