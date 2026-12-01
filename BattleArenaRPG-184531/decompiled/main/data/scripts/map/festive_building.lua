local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.shared_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.special_action_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.actions.special_actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L7_1.get_name = true
L7_1.on_click = true
L7_1.change_state = true
L8_1 = pairs
L9_1 = L2_1
L8_1, L9_1, L10_1 = L8_1(L9_1)
for L11_1, L12_1 in L8_1, L9_1, L10_1 do
  L13_1 = ""
  L14_1 = L11_1
  L15_1 = ""
  L13_1 = L13_1 .. L14_1 .. L15_1
  L14_1 = L7_1[L13_1]
  if L14_1 then
    L6_1[L11_1] = L12_1
  end
end
L8_1 = {}
L8_1.cyberd = true
L8_1.christmas = true
L8_1.nyear = false
L8_1.lunar = true
L8_1.patrick = false
L8_1.easter = true
L9_1 = {}
L9_1.halloween = true
L9_1.patrick = true
L9_1.nyear = true
L9_1.magic_tree = true
L10_1 = {}
L11_1 = {}
L11_1.x = 2
L11_1.y = 1
L10_1.patrick = L11_1
L11_1 = {}
L11_1.x = 0
L11_1.y = -12
L10_1.magic_tree = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = assert
  L4_2 = A1_2.category
  L3_2 = L3_2(L4_2)
  A0_2._action = L3_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = A0_2._action
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_info
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = {}
    L7_2 = {}
    L6_2.def = L7_2
  end
  L7_2 = L3_2.festive_controller
  A0_2._controller = L7_2
  L7_2 = A0_2._controller
  L8_2 = L7_2
  L7_2 = L7_2.load_info
  L7_2(L8_2)
  L7_2 = L6_2.def
  L7_2 = L7_2.reskin
  if not L7_2 then
    L7_2 = ""
  end
  L8_2 = L0_1.wraptable
  L9_2 = A1_2
  L10_2 = {}
  L11_2 = "festive_"
  L12_2 = L7_2
  L11_2 = L11_2 .. L12_2
  L10_2.animation = L11_2
  L11_2 = "festive_"
  L12_2 = L7_2
  L11_2 = L11_2 .. L12_2
  L10_2.mask = L11_2
  L11_2 = L8_1[L7_2]
  L10_2.dynamic = L11_2
  L11_2 = L9_1[L7_2]
  L10_2.ol_on_mask = L11_2
  L11_2 = L10_1[L7_2]
  L10_2.mask_offset = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  A0_2._def = L8_2
end

L6_1._init = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L5_1.play_skeleton_animation
  L4_2 = {}
  L5_2 = "/gamedata/art/"
  L6_2 = A1_2
  L7_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.skelet = L5_2
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L4_2.scale = L5_2
  L4_2.mix = 0
  L5_2 = A0_2._delay_container
  L4_2.container = L5_2
  L5_2 = A0_2.map
  L5_2 = L5_2.thread
  L4_2.thread = L5_2
  L4_2.dnt_remove = true
  L6_2 = A0_2
  L5_2 = A0_2.get_start_animations
  L5_2 = L5_2(L6_2)
  L4_2.play = L5_2
  L4_2.shared = true
  L3_2 = L3_2(L4_2)
  return L3_2
end

L6_1.load_animation = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L2_2.x = 75
  L2_2.y = 60
  return L1_2, L2_2
end

L6_1.get_delayed_container_params = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = A0_2.map
  L4_2 = L4_2.images_prefix
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  L3_2 = A0_2._delayed_images
  if not L3_2 then
    L3_2 = {}
    A0_2._delayed_images = L3_2
  end
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/image_cell.layout"
  L6_2 = ""
  L7_2 = nil
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L3_2.image = L2_2
  L3_2.visible = false
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2._delayed_images
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L2_2
end

L6_1.load_image = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_visible_state
  L1_2(L2_2)
end

L6_1.update_visual = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._action
  L1_2 = L4_1[L1_2]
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

L6_1.update_visible_state = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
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

L6_1.check_update_state = L11_1

function L11_1(A0_2, ...)
  local L1_2
end

L6_1.fix_selection_scale = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = A0_2._action
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.has_avail_trophy_reward
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.festive_quests
  L6_2 = L5_2
  L5_2 = L5_2.has_complete
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.collection_is_ready
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._controller
  L8_2 = L7_2
  L7_2 = L7_2.can_join
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L6_2 = false
  end
  L7_2 = L4_2 or L7_2
  L7_2 = L5_2 or L7_2
  if not L4_2 and not L5_2 then
    L7_2 = L6_2
  end
  return L7_2
end

L6_1.check_updated = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._def
  L1_2 = L1_2.dynamic
  if not L1_2 then
    L1_2 = A0_2._skeleton
    A0_2._skeleton = nil
    L2_2 = L6_1.baseclass
    L2_2 = L2_2.build_outline
    L3_2 = A0_2
    L2_2(L3_2)
    A0_2._skeleton = L1_2
  else
    L1_2 = L6_1.baseclass
    L1_2 = L1_2.build_outline
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L6_1.build_outline = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.x = -30
  L1_2.y = -20
  L1_2.width = 190
  L1_2.height = 170
  return L1_2
end

L6_1.get_delay_rect = L11_1
return L6_1
