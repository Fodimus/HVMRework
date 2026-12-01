local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L2_1 = require
L3_1 = "map.islands_building"
L2_1, L3_1, L4_1 = L2_1(L3_1)
L1_1 = L1_1(L2_1, L3_1, L4_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visual_state
  L1_2(L2_2)
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.Update
    L3_2 = 0
    L1_2(L2_2, L3_2)
  end
end

L1_1.load_visual = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.force_lock
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.unlock_level
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.get_islands_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_level
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L1_1.is_unlocked = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._fade_cont
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_visual_state
    L1_2(L2_2)
  end
end

L1_1.update_visual = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._skeleton
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.SetAttachement
  L5_2 = A1_2
  L6_2 = A2_2._container
  L3_2(L4_2, L5_2, L6_2)
end

L1_1.attach_slot = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._skeleton
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.RemoveAttachement
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L1_1.detach_slot = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.load_lock_sprite
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["islands.mine_building.tower_require"]
  L4_2 = A0_2._def
  L4_2 = L4_2.unlock_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.TextBox
  L4_2 = L4_2()
  L5_2 = fonts
  L5_2 = L5_2.main_10_ol
  L3_2.Font = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_CENTER
  L3_2.Align = L5_2
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2.Pos = L5_2
  L3_2.Text = L1_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = 0
  L8_2 = 25
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.Translate = L6_2
  L4_2.Scale = 2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.AddObject
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.lock_container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L1_1.load_lock_sprite = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Sandbox
  L1_2 = L1_2.SpineSlotViewCopy
  if L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    L1_2 = L1_2()
    A0_2._fade_mask = L1_2
    L1_2 = A0_2._fade_mask
    L2_2 = L1_2
    L1_2 = L1_2.AddObject
    L3_2 = Sandbox
    L3_2 = L3_2.SpineSlotViewCopy
    L4_2 = A0_2._skeleton
    L4_2 = L4_2.object
    L5_2 = L4_2
    L4_2 = L4_2.GetSlot
    L6_2 = "main"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  else
    L1_2 = assert
    L2_2 = A0_2._skeleton
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.create_new_object
    L1_2 = L1_2(L2_2)
    A0_2._fade_mask = L1_2
  end
  L1_2 = A0_2._fade_mask
  L1_2.Scale = 1.1
  L1_2 = A0_2._fade_mask
  L2_2 = {}
  L3_2 = -20
  L4_2 = -40
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._fade_cont = L1_2
  L1_2 = A0_2._fade_cont
  L2_2 = L1_2
  L1_2 = L1_2.SetTransformModificator
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = A0_2._fade_cont
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._fade_mask
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._fade_cont
  L1_2.Color = "#000000"
end

L1_1.create_fade_container = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L1_2 = L1_2.is_revenge
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.get_show_lock
  L2_2 = A0_2
  return L1_2(L2_2)
end

L1_1.get_show_lock = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.map
    L1_2 = L1_2.is_revenge
    if not L1_2 then
      L1_2 = "tap_gui"
      L2_2 = L2_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["islands.island_locked.caption"]
      L3_2.caption = L4_2
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["islands.mine_building.tower_require"]
      L7_2 = A0_2._def
      L7_2 = L7_2.unlock_level
      L5_2.level = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L3_2.text = L4_2
      L3_2.sound = L1_2
      L2_2(L3_2)
    end
  end
end

L1_1.on_click = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.map
    L1_2 = L1_2.is_revenge
    if not L1_2 then
      goto lbl_11
    end
  end
  L1_2 = false
  do return L1_2 end
  ::lbl_11::
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.check_touch
  L2_2 = A0_2
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L1_1.check_touch = L4_1

function L4_1(A0_2)
  local L1_2
end

L1_1.build_outline = L4_1

function L4_1(A0_2)
  local L1_2
end

L1_1.add_label = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L1_1.get_show_image = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L1_1.get_start_animations = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = A0_2._skeleton
    if L2_2 then
      L2_2 = A0_2._skeleton
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.AddAnimation
      L4_2 = "Loop"
      L5_2 = 0
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L1_1.update_animation = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._def
  L1_2 = L1_2.order
  if not L1_2 then
    L1_2 = -100
  end
  return L1_2
end

L1_1.get_order = L4_1

function L4_1(A0_2)
  local L1_2
end

L1_1.update_notification = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.build_sequency
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerScale
  L7_2 = A0_2.lock_container
  L8_2 = L7_2
  L7_2 = L7_2.GetTransformModificator
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.lock_container
  L7_2 = L7_2.Scale
  L5_2.Begin = L7_2
  L7_2 = A0_2.lock_container
  L7_2 = L7_2.Scale
  L7_2 = L7_2 * 2
  L5_2.End = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A0_2.lock_container
  L9_2 = L8_2
  L8_2 = L8_2.GetColorModificator
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.Begin = 1
  L6_2.End = 0
  L6_2[1] = L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.time = 0.5
  L3_2[1] = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L1_1.animate_open = L4_1
return L1_1
