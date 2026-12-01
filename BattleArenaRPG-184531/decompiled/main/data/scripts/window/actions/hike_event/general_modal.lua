local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = require
L1_1 = "ui.notification_popup"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.season_battle.reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.resource_drop_label"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.hike_event.rules_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.actions.hike_event.scroll_bar"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.anim.money_get"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "battle.resources_loader"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "hike_general_modal"
L19_1 = {}
L20_1 = {}
L21_1 = {}
L22_1 = 386
L23_1 = 459
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L20_1.center = 52
L20_1.image = "boat"
L20_1.animated_summer = true
L21_1 = {}
L22_1 = {}
L23_1 = 537
L24_1 = 553
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.position = L22_1
L21_1.center = 52
L21_1.image = "house"
L22_1 = {}
L23_1 = {}
L24_1 = 481
L25_1 = 187
L23_1[1] = L24_1
L23_1[2] = L25_1
L22_1.position = L23_1
L22_1.center = 35
L22_1.image = "knight"
L23_1 = {}
L24_1 = {}
L25_1 = 1230
L26_1 = 502
L24_1[1] = L25_1
L24_1[2] = L26_1
L23_1.position = L24_1
L23_1.center = 50
L23_1.image = "skelet"
L24_1 = {}
L25_1 = {}
L26_1 = 782
L27_1 = 220
L25_1[1] = L26_1
L25_1[2] = L27_1
L24_1.position = L25_1
L24_1.center = 28
L24_1.image = "skull"
L25_1 = {}
L26_1 = {}
L27_1 = 643
L28_1 = 385
L26_1[1] = L27_1
L26_1[2] = L28_1
L25_1.position = L26_1
L25_1.center = 70
L25_1.image = "stones"
L25_1.animated_summer = true
L26_1 = {}
L27_1 = {}
L28_1 = 1077
L29_1 = 295
L27_1[1] = L28_1
L27_1[2] = L29_1
L26_1.position = L27_1
L26_1.center = 10
L26_1.image = "totem"
L27_1 = {}
L28_1 = {}
L29_1 = 920
L30_1 = 443
L28_1[1] = L29_1
L28_1[2] = L30_1
L27_1.position = L28_1
L27_1.center = 50
L27_1.image = "tower"
L27_1.animated_winter = true
L27_1.animated_summer = true
L28_1 = {}
L29_1 = {}
L30_1 = 1219
L31_1 = 178
L29_1[1] = L30_1
L29_1[2] = L31_1
L28_1.position = L29_1
L28_1.center = 65
L28_1.image = "tree"
L28_1.animated_winter = true
L28_1.animated_summer = true
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L19_1[5] = L24_1
L19_1[6] = L25_1
L19_1[7] = L26_1
L19_1[8] = L27_1
L19_1[9] = L28_1
L20_1 = {}
L20_1.christmas = "winter"
L20_1.winter = "winter"
L20_1.summer = "summer"
L21_1 = 0.6

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hike_event/hike_event_window.layout"
  A0_2._time = 0
  L1_2 = {}
  A0_2.locked_update = L1_2
  L1_2 = {}
  A0_2.points = L1_2
end

L18_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = "hike_event"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L1_2 = A0_2._action_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.preload_art
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "window_content"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.content = L1_2
    L1_2 = A0_2.root
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.height
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.size = L2_2
    L1_2 = A0_2.root
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = 0
    L4_2 = 0
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
    L1_2 = application
    L1_2 = L1_2.background_file
    L2_2 = "shared/gamedata/art/hike_event/back_"
    L3_2 = A0_2._action_info
    L3_2 = L3_2.def
    L3_2 = L3_2.back_reskin
    L2_2 = L2_2 .. L3_2
    L1_2 = L1_2(L2_2)
    L2_2 = Sandbox
    L2_2 = L2_2.Background
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.Load
    L5_2 = L1_2
    L6_2 = application
    L6_2 = L6_2.resources
    L3_2(L4_2, L5_2, L6_2)
    L2_2.Filtered = true
    L2_2.Fullscreen = false
    L3_2 = Sandbox
    L3_2 = L3_2.ContainerBlend
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.AddObject
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "background_obj"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "area"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_2.width
    L8_2 = L4_2.height
    L9_2 = L2_2.Width
    L10_2 = L1_1.iif
    L11_2 = L2_2.Height
    L11_2 = L11_2 == 0
    L12_2 = 720
    L13_2 = L2_2.Height
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L6_2.height
    L11_2 = L11_2 / L10_2
    L5_2.Scale = L11_2
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = L11_2 * L9_2
    L13_2 = L13_2 - L7_2
    L13_2 = -0.5 * L13_2
    L14_2 = L11_2 * L10_2
    L14_2 = L14_2 - L8_2
    L14_2 = -0.5 * L14_2
    L12_2 = L12_2(L13_2, L14_2)
    L5_2.Translate = L12_2
    L4_2.object = L3_2
    L3_2.Order = -10
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "window_points"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = {}
    L13_2.bg_tr = L5_2
    L13_2.bg_obj_w = L4_2
    L13_2.bg_height = L10_2
    L13_2.bg_width = L9_2
    L13_2.bg_area = L6_2
    L13_2.points_window = L12_2
    L13_2.background_container = L3_2
    A0_2.bg = L13_2
    L13_2 = A0_2.resource_label
    if not L13_2 then
      L13_2 = L11_1
      L14_2 = A0_2.root
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "tickets_label"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = A0_2
      L13_2 = L13_2(L14_2, L15_2)
      A0_2.resource_label = L13_2
    end
    L13_2 = L3_1.instance
    L14_2 = L13_2.model
    L14_2 = L14_2.hike_assignments
    L15_2 = L14_2
    L14_2 = L14_2.dump_tasks
    L14_2 = L14_2(L15_2)
    A0_2.tasks = L14_2
    L14_2 = {}
    A0_2.points_size = L14_2
    L14_2 = A0_2.points_size
    L15_2 = {}
    L16_2 = L12_2.size
    L16_2 = L16_2.width
    L17_2 = L12_2.size
    L17_2 = L17_2.height
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2.window_points_size = L15_2
    L15_2 = A0_2
    L14_2 = A0_2.draw_points
    L14_2(L15_2)
    L14_2 = 1
    L15_2 = L5_1.hike_event_settings
    L15_2 = L15_2.assignments_max_place
    L16_2 = 1
    for L17_2 = L14_2, L15_2, L16_2 do
      L18_2 = A0_2.points
      L18_2 = L18_2[L17_2]
      L19_2 = A0_2.points_size
      L20_2 = {}
      L19_2[L17_2] = L20_2
      if L18_2 then
        L19_2 = A0_2.points_size
        L19_2 = L19_2[L17_2]
        L20_2 = {}
        L21_2 = L18_2.button_w
        L21_2 = L21_2.size
        L21_2 = L21_2.width
        L22_2 = L18_2.button_w
        L22_2 = L22_2.size
        L22_2 = L22_2.height
        L20_2[1] = L21_2
        L20_2[2] = L22_2
        L19_2.button_size = L20_2
        L19_2 = A0_2.points_size
        L19_2 = L19_2[L17_2]
        L20_2 = {}
        L21_2 = L18_2.button_w
        L21_2 = L21_2.position
        L21_2 = L21_2.left
        L22_2 = L12_2.size
        L22_2 = L22_2.width
        L21_2 = L21_2 / L22_2
        L22_2 = L18_2.button_w
        L22_2 = L22_2.position
        L22_2 = L22_2.top
        L23_2 = L12_2.size
        L23_2 = L23_2.height
        L22_2 = L22_2 / L23_2
        L20_2[1] = L21_2
        L20_2[2] = L22_2
        L19_2.button_w_pos = L20_2
        L19_2 = A0_2.points_size
        L19_2 = L19_2[L17_2]
        L20_2 = {}
        L21_2 = L18_2.rewards_w
        L21_2 = L21_2.position
        L21_2 = L21_2.left
        L22_2 = L12_2.size
        L22_2 = L22_2.width
        L21_2 = L21_2 / L22_2
        L22_2 = L18_2.rewards_w
        L22_2 = L22_2.position
        L22_2 = L22_2.top
        L23_2 = L12_2.size
        L23_2 = L23_2.height
        L22_2 = L22_2 / L23_2
        L20_2[1] = L21_2
        L20_2[2] = L22_2
        L19_2.rewards_w_pos = L20_2
      end
    end
    L15_2 = A0_2
    L14_2 = A0_2.add_anim
    L16_2 = A0_2.root
    L17_2 = L16_2
    L16_2 = L16_2.findWidget
    L18_2 = "scene_anim"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = "/images/animations/hike_event_map_"
    L19_2 = A0_2
    L18_2 = A0_2.get_back_animation_reskin
    L18_2 = L18_2(L19_2)
    L19_2 = ".nxa"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L18_2 = {}
    L19_2 = {}
    L20_2 = L9_2 * 0.5
    L21_2 = L10_2 * 0.5
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L18_2.position = L19_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = L14_2.controller
    L16_2 = L15_2
    L15_2 = L15_2.StartAnimation
    L17_2 = "Loop"
    L18_2 = 0
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = L14_2.container
    L15_2.Order = 1
    L15_2 = application
    L15_2 = L15_2.desktop_ui
    if L15_2 then
      L15_2 = L14_1
      L16_2 = L6_2
      L17_2 = A0_2.root
      L18_2 = L17_2
      L17_2 = L17_2.findWidget
      L19_2 = "h_scroll_bar"
      L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L17_2(L18_2, L19_2)
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      A0_2.scroll_bar = L15_2
      L15_2 = A0_2.scroll_bar
      L16_2 = L15_2
      L15_2 = L15_2.init
      L15_2(L16_2)
    end
    L16_2 = A0_2
    L15_2 = A0_2.update_content
    L15_2(L16_2)
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = math
    L16_2 = L16_2.max
    L17_2 = 0
    L18_2 = math
    L18_2 = L18_2.min
    L19_2 = L6_2.canvasSize
    L19_2 = L19_2.width
    L20_2 = L6_2.width
    L19_2 = L19_2 - L20_2
    L20_2 = L6_2.canvasSize
    L20_2 = L20_2.width
    L21_2 = L6_2.width
    L20_2 = L20_2 - L21_2
    L20_2 = L20_2 * 0.5
    L21_2 = L21_1
    L20_2 = L20_2 * L21_2
    L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L18_2(L19_2, L20_2)
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L16_2 = -L16_2
    L17_2 = 0
    L15_2 = L15_2(L16_2, L17_2)
    L6_2.scrollPos = L15_2
    A0_2.update_time = nil
    A0_2._lock_task_update = 0.5
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L18_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L1_2, L2_2 = L1_2(L2_2)
  A0_2._rewards = L2_2
  A0_2._action_info = L1_2
  L1_2 = A0_2._action_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_content
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.get_task_update_time
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L18_1.on_show_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.content_resize
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_background
  L1_2(L2_2)
  L1_2 = A0_2.scroll_bar
  if L1_2 then
    L1_2 = A0_2.scroll_bar
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L18_1.on_screen_resize = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.content
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.rect
  L3_2 = L3_2.w
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.h
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L1_2 = A0_2.content
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.rect
  L3_2 = L3_2.x
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.rect
  L4_2 = L4_2.y
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
end

L18_1.content_resize = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.bg
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.size
    L1_2 = L1_2.height
    L2_2 = A0_2.bg
    L2_2 = L2_2.bg_height
    L1_2 = L1_2 / L2_2
    L2_2 = A0_2.bg
    L2_2 = L2_2.bg_obj_w
    L2_2 = L2_2.height
    L3_2 = A0_2.bg
    L3_2 = L3_2.bg_obj_w
    L3_2 = L3_2.width
    L4_2 = A0_2.bg
    L4_2 = L4_2.bg_tr
    L4_2.Scale = L1_2
    L4_2 = A0_2.bg
    L4_2 = L4_2.bg_tr
    L5_2 = Sandbox
    L5_2 = L5_2.Vector2f
    L6_2 = A0_2.bg
    L6_2 = L6_2.bg_width
    L6_2 = L1_2 * L6_2
    L6_2 = L6_2 - L3_2
    L6_2 = -0.5 * L6_2
    L7_2 = 0
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.Translate = L5_2
    L4_2 = A0_2.bg
    L4_2 = L4_2.bg_area
    L4_2 = L4_2.width
    L5_2 = A0_2.bg
    L5_2 = L5_2.bg_area
    L5_2 = L5_2.width
    L6_2 = L21_1
    L7_2 = A0_2.bg
    L7_2 = L7_2.bg_width
    L6_2 = L6_2 * L7_2
    L6_2 = L6_2 * L1_2
    if L5_2 < L6_2 then
      L5_2 = L21_1
      L6_2 = A0_2.bg
      L6_2 = L6_2.bg_width
      L5_2 = L5_2 * L6_2
      L4_2 = L5_2 * L1_2
      L5_2 = A0_2.scroll_bar
      if L5_2 then
        L5_2 = A0_2.scroll_bar
        L6_2 = L5_2
        L5_2 = L5_2.get_visible
        L5_2 = L5_2(L6_2)
        if not L5_2 then
          L5_2 = A0_2.scroll_bar
          L6_2 = L5_2
          L5_2 = L5_2.set_visible
          L7_2 = true
          L5_2(L6_2, L7_2)
        end
      end
    else
      L5_2 = A0_2.scroll_bar
      if L5_2 then
        L5_2 = A0_2.scroll_bar
        L6_2 = L5_2
        L5_2 = L5_2.get_visible
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = A0_2.scroll_bar
          L6_2 = L5_2
          L5_2 = L5_2.set_visible
          L7_2 = false
          L5_2(L6_2, L7_2)
        end
      end
    end
    L5_2 = A0_2.bg
    L5_2 = L5_2.bg_area
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L4_2
    L8_2 = A0_2.bg
    L8_2 = L8_2.bg_area
    L8_2 = L8_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.canvasSize = L6_2
    L5_2 = A0_2.bg
    L5_2 = L5_2.bg_area
    L5_2 = L5_2.height
    L6_2 = A0_2.bg
    L6_2 = L6_2.bg_obj_w
    L6_2 = L6_2.height
    L5_2 = L5_2 / L6_2
    L6_2 = A0_2.points_size
    L6_2 = L6_2.window_points_size
    L6_2 = L6_2[1]
    L6_2 = L6_2 * L5_2
    L7_2 = A0_2.points_size
    L7_2 = L7_2.window_points_size
    L7_2 = L7_2[2]
    L7_2 = L7_2 * L5_2
    L8_2 = A0_2.bg
    L8_2 = L8_2.points_window
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = L6_2
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L8_2 = A0_2.bg
    L8_2 = L8_2.points_window
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L4_2 - L6_2
    L10_2 = 0.5 * L10_2
    L11_2 = 20 * L1_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L8_2 = 1
    L9_2 = L5_1.hike_event_settings
    L9_2 = L9_2.assignments_max_place
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = A0_2.points
      L12_2 = L12_2[L11_2]
      L13_2 = A0_2.points_size
      L13_2 = L13_2[L11_2]
      L14_2 = L13_2.button_size
      L14_2 = L14_2[1]
      L14_2 = L14_2 * L5_2
      L15_2 = L12_2.rewards_w
      L15_2 = L15_2.size
      L15_2 = L15_2.width
      L14_2 = L14_2 - L15_2
      L14_2 = L14_2 / 2
      L15_2 = L13_2.button_w_pos
      L15_2 = L15_2[2]
      L15_2 = L15_2 * L7_2
      L16_2 = L12_2.rewards_w
      L16_2 = L16_2.size
      L16_2 = L16_2.height
      L15_2 = L15_2 - L16_2
      L16_2 = L12_2.rewards_w
      L17_2 = MyGUI
      L17_2 = L17_2.IntPoint
      L18_2 = L13_2.button_w_pos
      L18_2 = L18_2[1]
      L18_2 = L18_2 * L6_2
      L18_2 = L18_2 + L14_2
      L19_2 = L15_2
      L17_2 = L17_2(L18_2, L19_2)
      L16_2.position = L17_2
      L16_2 = L12_2.button_w
      L17_2 = MyGUI
      L17_2 = L17_2.IntSize
      L18_2 = L13_2.button_size
      L18_2 = L18_2[1]
      L18_2 = L18_2 * L5_2
      L19_2 = L13_2.button_size
      L19_2 = L19_2[2]
      L19_2 = L19_2 * L5_2
      L17_2 = L17_2(L18_2, L19_2)
      L16_2.size = L17_2
      L16_2 = L12_2.button_w
      L17_2 = MyGUI
      L17_2 = L17_2.IntPoint
      L18_2 = L13_2.button_w_pos
      L18_2 = L18_2[1]
      L18_2 = L18_2 * L6_2
      L19_2 = L13_2.button_w_pos
      L19_2 = L19_2[2]
      L19_2 = L19_2 * L7_2
      L17_2 = L17_2(L18_2, L19_2)
      L16_2.position = L17_2
    end
  end
end

L18_1.setup_background = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.get_action_info
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2._lock_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.update_time
    if L3_2 then
      L3_2 = A0_2.update_time
      if L2_2 > L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_tasks
        L3_2(L4_2)
        L4_2 = A0_2
        L3_2 = A0_2.update_animations
        L3_2(L4_2)
      end
    end
  end
  L2_2 = A0_2._lock_task_update
  if L2_2 then
    L2_2 = A0_2._lock_task_update
    L2_2 = L2_2 - A1_2
    A0_2._lock_task_update = L2_2
    L2_2 = A0_2._lock_task_update
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.update_tasks
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.scroll_bar
  if L2_2 then
    L2_2 = A0_2.scroll_bar
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
  L2_2 = A0_2._outline_builder
  if L2_2 then
    L2_2 = A0_2._outline_builder
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L18_1.update = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_task_update_time
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_animations
  L2_2(L3_2)
end

L18_1.process_events = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.update_is_lock
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  A0_2._lock_task_update = nil
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hike_assignments
  L4_2 = L2_2
  L3_2 = L2_2.need_reset
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L10_1.reset_cooldown
    L4_2 = {}
    L4_2.type = "update"
    L4_2.category = "hikes"
    L3_2 = L3_2(L4_2)
    L5_2 = L1_2
    L4_2 = L1_2.execute_drop
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_task_update_time
  L3_2(L4_2)
end

L18_1.update_tasks = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hike_assignments
  L4_2 = L2_2
  L3_2 = L2_2.get_next_update
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.update_time = L3_2
end

L18_1.get_task_update_time = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.hike_event
  return L2_2
end

L18_1.get_model = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    if L4_2 then
      L4_2 = L3_2.end_at
      if L2_2 < L4_2 then
        L4_2 = L3_2
        L5_2 = L1_2.model
        L5_2 = L5_2.actions
        L5_2 = L5_2.hike_event
        L6_2 = L5_2
        L5_2 = L5_2.get_rewards
        L7_2 = L2_2
        L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
        return L4_2, L5_2, L6_2, L7_2
    end
  end
  else
    L4_2 = nil
    return L4_2
  end
end

L18_1.get_action_info = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.hike_event
  L4_2 = L2_2
  L3_2 = L2_2.get_pass
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = "hike_event/common/icon_pass.nxi"
  if L3_2 then
    L4_2 = "hike_event/common/icon_pass_advanced.nxi"
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pass_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/"
  L9_2 = L4_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "activate"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_active"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "header"
  L7_2 = L7_2(L8_2, L9_2)
  if L3_2 then
    L5_2.visible = true
    L8_2 = TRSTR
    L8_2 = L8_2["subscribe.upgrade"]
    L5_2.caption = L8_2
    L9_2 = L2_2
    L8_2 = L2_2.has_advance_donate_pass
    L11_2 = L1_2
    L10_2 = L1_2.server_time
    L10_2, L11_2 = L10_2(L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L7_2.visible = false
      L5_2.visible = false
      L6_2.visible = true
      L8_2 = TRSTR
      L8_2 = L8_2["vip_tree_pass.active"]
      L6_2.caption = L8_2
    end
  else
    L5_2.visible = true
    L8_2 = TRSTR
    L8_2 = L8_2.ACTIVATE
    L5_2.caption = L8_2
  end
  L8_2 = L7_1.setup_button_click
  L9_2 = L5_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.has_advance_donate_pass
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3, L3_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    if not L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_pass_window
      L0_3(L1_3)
    end
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L7_1.setup_button_click
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "tickets_label"
  L9_2 = L9_2(L10_2, L11_2)
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = {}
    L1_3.color = "#ffffff"
    L2_3 = TRSTR
    L3_3 = "icon_hike_tickets_"
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.get_reskin
    L4_3 = L4_3(L5_3)
    if not L4_3 then
      L4_3 = "common"
    end
    L3_3 = L3_3 .. L4_3
    L2_3 = L2_3[L3_3]
    L3_3 = L1_1.format
    L4_3 = TRSTR
    L4_3 = L4_3["hike_event.hike_tickets_description"]
    L5_3 = {}
    L5_3.point_icon = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L1_3.title = L3_3
    L3_3 = A0_2.sb_popup
    L4_3 = L3_3
    L3_3 = L3_3.update_info
    L5_3 = L1_3
    L3_3(L4_3, L5_3)
    L3_3 = A0_2.sb_popup
    L3_3 = L3_3.root
    L4_3 = L3_3
    L3_3 = L3_3.show_on_widget
    L5_3 = A0_3
    L3_3(L4_3, L5_3)
  end
  
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.setup_trophy_road_panel
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.content_resize
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.setup_background
  L8_2(L9_2)
end

L18_1.update_content = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = require
    L1_3 = "window.choose_pass.choose_hike_event_pass_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_animations
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_task_update_time
      L1_3(L2_3)
      L1_3 = A1_2
      if L1_3 then
        L1_3 = A1_2
        L2_3 = L1_3
        L1_3 = L1_3.on_buy_pass
        L1_3(L2_3)
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L18_1.show_pass_window = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hike_points_label
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = pairs
  L2_2 = A0_2.hike_points_label
  L2_2 = L2_2._resource
  L2_2 = L2_2._lockers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = true
    return L6_2
  end
  L1_2 = false
  return L1_2
end

L18_1.need_anim_road = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "trophy_road_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "progress_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.hike_points_label
  if not L6_2 then
    L6_2 = L11_1
    L7_2 = L5_2
    L8_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2)
    A0_2.hike_points_label = L6_2
  end
  L4_2.visible = true
  L7_2 = L3_2
  L6_2 = L3_2.get_next_rewards
  L8_2 = L2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L9_2 = L3_2
    L8_2 = L3_2.get_rewards_by_target
    L10_2 = L6_2.progress_target
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = nil
    L10_2 = ipairs
    L11_2 = L8_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      if L14_2 ~= L6_2 then
        L9_2 = L14_2
        break
      end
    end
    L11_2 = L3_2
    L10_2 = L3_2.get_current_progress
    L10_2 = L10_2(L11_2)
    L11_2 = L7_2 or L11_2
    if not L7_2 then
      L11_2 = 0
    end
    L12_2 = L6_2.progress_target
    L14_2 = A0_2
    L13_2 = A0_2.need_anim_road
    L13_2 = L13_2(L14_2)
    if L13_2 then
      L13_2 = {}
      L13_2.progress = L10_2
      L13_2.start = L11_2
      L13_2.finish = L12_2
      A0_2.trophy_road_cache = L13_2
    else
      L14_2 = A0_2
      L13_2 = A0_2.fill_trophy_progress
      L15_2 = L10_2
      L16_2 = L11_2
      L17_2 = L12_2
      L13_2(L14_2, L15_2, L16_2, L17_2)
    end
    L14_2 = L4_2
    L13_2 = L4_2.findWidget
    L15_2 = "reward_container"
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.fill_trophy_reward
    L16_2 = L13_2
    L17_2 = L6_2
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = A0_2.last_progress
    if not L14_2 then
      A0_2.last_progress = L10_2
    end
    if L9_2 then
      L15_2 = L4_2
      L14_2 = L4_2.findWidget
      L16_2 = "reward_container_2"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = A0_2
      L15_2 = A0_2.fill_trophy_reward
      L17_2 = L14_2
      L18_2 = L9_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "red_dot"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L3_2
  L9_2 = L3_2.has_avail_rewards
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    L10_2 = L3_2
    L9_2 = L3_2.endless_bank_ready
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
  end
  L8_2.visible = L9_2
end

L18_1.setup_trophy_road_panel = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = L12_1.add_hike_tickets
  L1_2()
end

L18_1.on_add_currency_MouseButtonClick = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "trophy_road_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A3_2 - A2_2
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "full_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.progressRange = L5_2
  L7_2 = A1_2 - A2_2
  L6_2.progressPosition = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L9_2 = " / "
  L10_2 = A3_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
end

L18_1.fill_trophy_progress = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.instance
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hike_event
  L6_2 = L8_1.prepear_reward_data
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = A2_2.progress_target
  L6_2.progress = L7_2
  L7_2 = A2_2.donate_id
  L6_2.donate_id = L7_2
  L7_2 = A2_2.id
  L6_2.item_id = L7_2
  L7_2 = A2_2.reward_id
  L6_2.id = L7_2
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/hike_event/common/icon_pass.nxi"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2.donate_id
  if L8_2 then
    L8_2 = L6_2.donate_id
    L9_2 = L5_1.hike_event_settings
    L9_2 = L9_2.advanced_pass_donate_id
    if L8_2 == L9_2 then
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.GetDelayedImage
      L10_2 = "gamedata/art/hike_event/common/icon_pass_advanced.nxi"
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L8_2
    end
  end
  L8_2 = L6_2.donate_id
  if L8_2 then
    L9_2 = L5_2
    L8_2 = L5_2.has_pass
    L10_2 = L4_2
    L11_2 = L6_2.donate_id
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L7_2 = nil
    end
  end
  L8_2 = {}
  L8_2.is_small = true
  L9_2 = L6_2.donate_id
  L8_2.is_donate = L9_2
  L10_2 = L5_2
  L9_2 = L5_2.is_trophy_reward_taken
  L11_2 = L6_2.item_id
  L12_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.disabled = L9_2
  L8_2.badge = L7_2
  L9_2 = L8_1.fill_event_reward
  L10_2 = A1_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L18_1.fill_trophy_reward = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.hike_event.rewards_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L18_1.on_trophy_road_panel_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L5_1.hike_event_settings
  L2_2 = L2_2.assignments_max_place
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.setup_item
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_animations
  L1_2(L2_2)
end

L18_1.draw_points = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L5_1.hike_event_settings
  L2_2 = L2_2.assignments_max_place
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.setup_item
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L18_1.update_points = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.place
    if L8_2 == A2_2 then
      L8_2 = L3_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.hike_assignments
      L9_2 = L8_2
      L8_2 = L8_2.get_task
      L10_2 = L7_2.task_id
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2
      L10_2 = L7_2
      return L9_2, L10_2
    end
  end
  L3_2 = nil
  return L3_2
end

L18_1.find_task_by_place = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2._action_info
  L1_2 = L1_2.def
  L1_2 = L1_2.back_reskin
  L1_2 = L20_1[L1_2]
  return L1_2
end

L18_1.get_back_animation_reskin = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2._action_info
  L1_2 = L1_2.def
  L1_2 = L1_2.reskin
  return L1_2
end

L18_1.get_reskin = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = L7_1.setup_hover_with_outline
  L7_2 = A3_2
  L8_2 = A4_2
  L9_2 = A5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1.create_delayed_container
  L8_2 = {}
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.AddObject
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.bg
  L8_2 = L8_2.background_container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = A1_2.image
  if L9_2 == "tower" then
    L9_2 = {}
    L10_2 = A1_2.position
    L10_2 = L10_2[1]
    L10_2 = L10_2 - 18
    L10_2 = L10_2 - A3_2
    L11_2 = A1_2.position
    L11_2 = L11_2[2]
    L11_2 = L11_2 + 21
    L11_2 = L11_2 - A3_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.Translate = L9_2
  else
    L9_2 = A1_2.image
    if L9_2 == "tree" then
      if A2_2 == "winter" then
        L9_2 = {}
        L10_2 = A1_2.position
        L10_2 = L10_2[1]
        L10_2 = L10_2 - 6
        L10_2 = L10_2 - A3_2
        L11_2 = A1_2.position
        L11_2 = L11_2[2]
        L11_2 = L11_2 - 15
        L11_2 = L11_2 - A3_2
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L8_2.Translate = L9_2
      else
        L9_2 = {}
        L10_2 = A1_2.position
        L10_2 = L10_2[1]
        L10_2 = L10_2 + 4
        L10_2 = L10_2 - A3_2
        L11_2 = A1_2.position
        L11_2 = L11_2[2]
        L11_2 = L11_2 + 15
        L11_2 = L11_2 - A3_2
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L8_2.Translate = L9_2
      end
    else
      L9_2 = A1_2.image
      if L9_2 == "stones" then
        if A2_2 == "winter" then
          L9_2 = {}
          L10_2 = A1_2.position
          L10_2 = L10_2[1]
          L10_2 = L10_2 - A3_2
          L11_2 = A1_2.position
          L11_2 = L11_2[2]
          L11_2 = L11_2 - A3_2
          L9_2[1] = L10_2
          L9_2[2] = L11_2
          L8_2.Translate = L9_2
        else
          L9_2 = {}
          L10_2 = A1_2.position
          L10_2 = L10_2[1]
          L10_2 = L10_2 + 18
          L10_2 = L10_2 - A3_2
          L11_2 = A1_2.position
          L11_2 = L11_2[2]
          L11_2 = L11_2 + 14
          L11_2 = L11_2 - A3_2
          L9_2[1] = L10_2
          L9_2[2] = L11_2
          L8_2.Translate = L9_2
        end
      else
        L9_2 = A1_2.image
        if L9_2 == "boat" then
          if A2_2 == "winter" then
            L9_2 = {}
            L10_2 = A1_2.position
            L10_2 = L10_2[1]
            L10_2 = L10_2 - A3_2
            L11_2 = A1_2.position
            L11_2 = L11_2[2]
            L11_2 = L11_2 - A3_2
            L9_2[1] = L10_2
            L9_2[2] = L11_2
            L8_2.Translate = L9_2
          else
            L9_2 = {}
            L10_2 = A1_2.position
            L10_2 = L10_2[1]
            L10_2 = L10_2 + 2
            L10_2 = L10_2 - A3_2
            L11_2 = A1_2.position
            L11_2 = L11_2[2]
            L11_2 = L11_2 + 9
            L11_2 = L11_2 - A3_2
            L9_2[1] = L10_2
            L9_2[2] = L11_2
            L8_2.Translate = L9_2
          end
        else
          L9_2 = {}
          L10_2 = A1_2.position
          L10_2 = L10_2[1]
          L10_2 = L10_2 - A3_2
          L11_2 = A1_2.position
          L11_2 = L11_2[2]
          L11_2 = L11_2 - A3_2
          L9_2[1] = L10_2
          L9_2[2] = L11_2
          L8_2.Translate = L9_2
        end
      end
    end
  end
end

L18_1.add_sprite = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "assignment_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_back_animation_reskin
  L3_2 = L3_2(L4_2)
  L4_2 = L19_1[A1_2]
  L5_2 = 10
  L6_2 = nil
  L7_2 = "animated_"
  L8_2 = L3_2
  L7_2 = L7_2 .. L8_2
  L7_2 = L4_2[L7_2]
  if not L7_2 then
    L7_2 = L7_1.create_delayed_container
    L8_2 = {}
    L9_2 = {}
    L10_2 = 0
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.pos = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
    L6_2.Order = 1
    L7_2 = A0_2.bg
    L7_2 = L7_2.background_container
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L4_2.position
    L9_2 = L9_2[1]
    L10_2 = L4_2.position
    L10_2 = L10_2[2]
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.Translate = L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    while true do
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.resources_loaded
      L0_3 = L0_3(L1_3)
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = application
    L0_3 = L0_3.resources
    L1_3 = L0_3
    L0_3 = L0_3.GetDelayedImage
    L2_3 = "gamedata/art/hike_event/buildings/"
    L3_3 = L3_2
    L4_3 = "/"
    L5_3 = L4_2.image
    L6_3 = ".nxi"
    L2_3 = L2_3 .. L3_3 .. L4_3 .. L5_3 .. L6_3
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L1_1.new
    L2_3 = {}
    L3_3 = Sandbox
    L3_3 = L3_3.Sprite
    L3_3 = L3_3()
    L2_3.Image = L0_3
    L2_3[1] = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.add_sprite
    L4_3 = L4_2
    L5_3 = L3_2
    L6_3 = L5_2
    L7_3 = L1_3
    L8_3 = L2_2
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    L2_3 = "animated_"
    L3_3 = L3_2
    L2_3 = L2_3 .. L3_3
    L2_3 = L4_2[L2_3]
    if not L2_3 then
      L2_3 = L6_2
      L3_3 = L2_3
      L2_3 = L2_3.AddObject
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
    end
  end
  
  L7_2(L8_2, L9_2)
  if L2_2 then
    L2_2.inheritsPick = false
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "rewards_"
    L10_2 = A1_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "assignment_"
    L11_2 = A1_2
    L12_2 = "_animation"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.add_anim
    L11_2 = L8_2
    L12_2 = "/images/animations/hike_event_badges_"
    L13_2 = L3_2
    L14_2 = ".nxa"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L13_2 = {}
    L13_2.scale = 0.4
    L14_2 = {}
    L15_2 = L4_2.position
    L15_2 = L15_2[1]
    L16_2 = L4_2.center
    L15_2 = L15_2 + L16_2
    L16_2 = L4_2.position
    L16_2 = L16_2[2]
    L16_2 = L16_2 - 80
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.position = L14_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L9_2.container
    L10_2.Visible = false
    L10_2 = A0_2.points
    L11_2 = {}
    L11_2.button_w = L2_2
    L11_2.skeleton = L9_2
    L11_2.rewards_w = L7_2
    L10_2[A1_2] = L11_2
    L10_2 = L7_1.setup_button_click
    L11_2 = L2_2
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.find_task_by_place
      L2_3 = A0_2.tasks
      L3_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      if L0_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.click_item
        L3_3 = L2_2
        L4_3 = L0_3
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = L7_1.setup_button_click
    L11_2 = L7_2
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.find_task_by_place
      L2_3 = A0_2.tasks
      L3_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      if L0_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.take_reward
        L3_3 = L0_3
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.get_reskin
        L4_3, L5_3 = L4_3(L5_3)
        L1_3(L2_3, L3_3, L4_3, L5_3)
      end
      L7_2.visible = false
    end
    
    L10_2(L11_2, L12_2)
  else
    L2_2.inheritsPick = true
  end
end

L18_1.setup_item = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.hike_assignments
  L4_2 = L3_2
  L3_2 = L3_2.dump_tasks
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hike_event
  L6_2 = L4_2
  L5_2 = L4_2.get_last_active_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L6_2 = L5_2.reskin
  L7_2 = L1_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.festive_event
  L8_2 = L7_2
  L7_2 = L7_2.get_last_active_def
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.reskin
  L9_2 = 1
  L10_2 = L5_1.hike_event_settings
  L10_2 = L10_2.assignments_max_place
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = A0_2
    L13_2 = A0_2.find_task_by_place
    L15_2 = L3_2
    L16_2 = L12_2
    L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2)
    L16_2 = A0_2
    L15_2 = A0_2.find_task_by_place
    L17_2 = A0_2.tasks
    L18_2 = L12_2
    L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
    L17_2 = A0_2.points
    L17_2 = L17_2[L12_2]
    if L17_2 then
      L18_2 = L17_2.button_w
      L18_2.inheritsPick = true
      L18_2 = L17_2.skeleton
      L18_2 = L18_2.container
      L18_2.Visible = false
      L18_2 = A0_2.root
      L19_2 = L18_2
      L18_2 = L18_2.findWidget
      L20_2 = "rewards_"
      L21_2 = L12_2
      L20_2 = L20_2 .. L21_2
      L18_2 = L18_2(L19_2, L20_2)
      if L13_2 then
        L19_2 = A0_2.points
        L20_2 = L13_2.place
        L19_2 = L19_2[L20_2]
        L20_2 = L19_2.button_w
        L20_2.inheritsPick = false
        L20_2 = L19_2.skeleton
        L20_2 = L20_2.controller
        controller = L20_2
        L21_2 = L13_2
        L20_2 = L13_2.get_state
        L22_2 = L2_2
        L20_2 = L20_2(L21_2, L22_2)
        L22_2 = A0_2
        L21_2 = A0_2.get_task_color
        L23_2 = L13_2
        L21_2 = L21_2(L22_2, L23_2)
        L22_2 = L19_2.skeleton
        L22_2 = L22_2.container
        L22_2.Visible = false
        L22_2 = L4_1.assignments_state
        L22_2 = L22_2.generated
        if L20_2 == L22_2 then
          L22_2 = L19_2.skeleton
          L22_2 = L22_2.container
          L22_2.Visible = true
          if L16_2 then
            L22_2 = L16_2.generate_at
            L23_2 = L14_2.generate_at
            if L22_2 == L23_2 then
              goto lbl_93
            end
          end
          L22_2 = controller
          L23_2 = L22_2
          L22_2 = L22_2.StartAnimation
          L24_2 = L21_2
          L25_2 = "Appear"
          L24_2 = L24_2 .. L25_2
          L25_2 = 1
          L22_2(L23_2, L24_2, L25_2)
          ::lbl_93::
          L22_2 = controller
          L23_2 = L22_2
          L22_2 = L22_2.AddAnimation
          L24_2 = L21_2
          L25_2 = "Idle"
          L24_2 = L24_2 .. L25_2
          L25_2 = 0
          L22_2(L23_2, L24_2, L25_2)
          L18_2.visible = false
        else
          L22_2 = L4_1.assignments_state
          L22_2 = L22_2.accepted
          if L20_2 == L22_2 then
            L22_2 = L19_2.skeleton
            L22_2 = L22_2.container
            L22_2.Visible = true
            L22_2 = controller
            L23_2 = L22_2
            L22_2 = L22_2.StartAnimation
            L24_2 = "Clock"
            L25_2 = 1
            L22_2(L23_2, L24_2, L25_2)
            L22_2 = controller
            L23_2 = L22_2
            L22_2 = L22_2.AddAnimation
            L24_2 = "Clock"
            L25_2 = 0
            L22_2(L23_2, L24_2, L25_2)
          else
            L22_2 = L4_1.assignments_state
            L22_2 = L22_2.completed
            if L20_2 == L22_2 then
              L18_2.visible = true
              L23_2 = A0_2
              L22_2 = A0_2.get_task_rewards
              L24_2 = L13_2
              L22_2 = L22_2(L23_2, L24_2)
              L24_2 = L18_2
              L23_2 = L18_2.findWidget
              L25_2 = "rewards_container"
              L23_2 = L23_2(L24_2, L25_2)
              L24_2 = ipairs
              L25_2 = L22_2
              L24_2, L25_2, L26_2 = L24_2(L25_2)
              for L27_2, L28_2 in L24_2, L25_2, L26_2 do
                L29_2 = L28_2.type
                L30_2 = L4_1.reward_type
                L30_2 = L30_2.festive_item
                if L29_2 == L30_2 then
                  L29_2 = {}
                  L29_2.reskin = L8_2
                  L29_2.scale = 0.7
                  L28_2.conf = L29_2
                else
                  L29_2 = {}
                  L29_2.reskin = L6_2
                  L29_2.scale = 0.7
                  L28_2.conf = L29_2
                end
              end
              L25_2 = A0_2
              L24_2 = A0_2.fill_rewards
              L26_2 = L23_2
              L27_2 = L22_2
              L24_2(L25_2, L26_2, L27_2)
            end
          end
        end
      elseif L16_2 then
        L18_2.visible = false
      end
    end
  end
  A0_2.tasks = L3_2
end

L18_1.update_animations = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hike_event
  L6_2 = A1_2
  L5_2 = A1_2.dump_reward
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = L4_2
  L7_2 = L4_2.has_pass
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L5_1.hike_event_settings
    L8_2 = L8_2.pass_mult
    if L8_2 then
      goto lbl_20
    end
  end
  L8_2 = 1
  ::lbl_20::
  L10_2 = A1_2
  L9_2 = A1_2.dump_defenders
  L9_2 = L9_2(L10_2)
  L11_2 = A1_2
  L10_2 = A1_2.check_heroes_tag
  L12_2 = L9_2
  L13_2 = L2_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L10_2 = L5_1.hike_event_settings
    L10_2 = L10_2.tag_mult
    if L10_2 then
      goto lbl_33
    end
  end
  L10_2 = 0
  ::lbl_33::
  L12_2 = L4_2
  L11_2 = L4_2.has_pass
  L13_2 = L3_2
  L15_2 = L4_2
  L14_2 = L4_2.get_advanced_pass_donate_id
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2)
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  if L11_2 then
    L11_2 = L5_1.hike_event_settings
    L8_2 = L11_2.advanced_mult
  end
  L11_2 = ipairs
  L12_2 = L5_2.drop_def
  L12_2 = L12_2.drop
  L12_2 = L12_2.by_drop_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.drop_type
    L17_2 = L4_1.drop_type
    L17_2 = L17_2.festive_item
    if L16_2 == L17_2 then
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L6_2
      L18_2 = {}
      L19_2 = L4_1.reward_type
      L19_2 = L19_2.festive_item
      L18_2.type = L19_2
      L19_2 = L15_2.count
      L18_2.amount = L19_2
      L16_2(L17_2, L18_2)
    else
      L16_2 = L15_2.drop_type
      L17_2 = L4_1.drop_type
      L17_2 = L17_2.hike_points
      if L16_2 == L17_2 then
        L16_2 = L15_2.count
        L16_2 = L16_2 * L8_2
        L17_2 = math
        L17_2 = L17_2.ceil
        L18_2 = L10_2 / 100
        L18_2 = L16_2 * L18_2
        L18_2 = L16_2 + L18_2
        L17_2 = L17_2(L18_2)
        L16_2 = L17_2
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L6_2
        L19_2 = {}
        L20_2 = L4_1.reward_type
        L20_2 = L20_2.hike_points
        L19_2.type = L20_2
        L19_2.amount = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  return L6_2
end

L18_1.get_task_rewards = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = 0
  L4_2 = {}
  L4_2.x = 0
  L4_2.y = 0
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.conf
    if not L10_2 then
      L10_2 = {}
    end
    L11_2 = L8_1.create_mini_reward_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = L4_2
    L15_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = L4_2.x
    L13_2 = L11_2.width
    L12_2 = L12_2 + L13_2
    L12_2 = L12_2 + 3
    L4_2.x = L12_2
    L12_2 = L10_2.text_color
    if L12_2 then
      L13_2 = L11_2
      L12_2 = L11_2.findSkinWidget
      L14_2 = "x_value"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = MyGUI
      L13_2 = L13_2.LanguageManager
      L13_2 = L13_2.getOnlyText
      L14_2 = L12_2.caption
      L13_2 = L13_2(L14_2)
      L14_2 = L10_2.text_color
      L15_2 = L13_2
      L14_2 = L14_2 .. L15_2
      L12_2.caption = L14_2
    end
  end
  L5_2 = L4_2.x
  L5_2 = L5_2 - 3
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 50
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L6_2 - L5_2
  L8_2 = L8_2 / 2
  L9_2 = 4
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.position = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L5_2
  L9_2 = 40
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.size = L7_2
end

L18_1.fill_rewards = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = {}
  end
  if A1_2 then
    L5_2 = {}
    L5_2.name = A2_2
    L6_2 = L4_2.scale
    if not L6_2 then
      L6_2 = 1
    end
    L5_2.scale = L6_2
    A1_2.object = nil
    L6_2 = A1_2.Thread
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    A1_2.inheritsPick = true
    L6_2 = L6_1.load_skeleton_animation
    L7_2 = {}
    L8_2 = L5_2.name
    L7_2.skelet = L8_2
    L8_2 = L5_2.scale
    L7_2.scale = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.position
    if L7_2 then
      L7_2 = L6_2.transform
      L8_2 = {}
      L9_2 = L4_2.position
      L9_2 = L9_2[1]
      L10_2 = L4_2.position
      L10_2 = L10_2[2]
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.Translate = L8_2
    end
    L7_2 = A1_2.Thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2.controller
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.bg
    L7_2 = L7_2.background_container
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = L6_2.container
    L7_2(L8_2, L9_2)
    return L6_2
  end
end

L18_1.add_anim = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_task_color
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L4_2 = "Idle"
  L3_2 = L3_2 .. L4_2
  return L3_2
end

L18_1.get_start_animation = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    L2_2 = "Green_"
    return L2_2
  else
    L2_2 = A1_2.complexity
    L3_2 = L4_1.assignments_complexity
    L3_2 = L3_2.hard
    if L2_2 == L3_2 then
      L3_2 = "Red_"
      return L3_2
    else
      L3_2 = L4_1.assignments_complexity
      L3_2 = L3_2.normal
      if L2_2 == L3_2 then
        L3_2 = "Yellow_"
        return L3_2
      else
        L3_2 = "Green_"
        return L3_2
      end
    end
  end
end

L18_1.get_task_color = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.update_is_lock
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return
  end
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A2_2
  L5_2 = A2_2.get_state
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "hike_event"
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_1.assignments_state
  L7_2 = L7_2.none
  if L5_2 ~= L7_2 then
    L7_2 = L4_1.assignments_state
    L7_2 = L7_2.rotten
    if L5_2 == L7_2 then
    else
      L7_2 = L4_1.assignments_state
      L7_2 = L7_2.completed
      if L5_2 == L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.take_reward
        L9_2 = A2_2
        L10_2 = L6_2.def
        L10_2 = L10_2.reskin
        L7_2(L8_2, L9_2, L10_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.start_thread
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
          L0_3 = A2_2.place
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.lock_update
          L3_3 = L0_3
          L1_3(L2_3, L3_3)
          L1_3 = {}
          L2_3 = A2_2.complexity
          L1_3.complexity = L2_3
          L2_3 = A2_2.key
          L1_3.key = L2_3
          L2_3 = A2_2.is_donate
          L1_3.is_donate = L2_3
          L2_3 = L6_2.active
          if L2_3 then
            L2_3 = require
            L3_3 = "window.actions.hike_event.hike_window"
            L2_3 = L2_3(L3_3)
            L3_3 = A2_2
            L4_3 = L6_2.end_at
            L5_3 = A0_2
            L2_3 = L2_3(L3_3, L4_3, L5_3)
            L4_3 = L2_3
            L3_3 = L2_3.show
            L3_3(L4_3)
            L4_3 = L2_3
            L3_3 = L2_3.wait_close
            L3_3(L4_3)
            L3_3 = A0_2
            L4_3 = L3_3
            L3_3 = L3_3.unlock_update
            L5_3 = L0_3
            L3_3(L4_3, L5_3)
            L3_3 = L2_3._rewarded
            if L3_3 then
              L3_3 = L7_1.absolute_center
              L4_3 = A0_2.points
              L4_3 = L4_3[L0_3]
              L4_3 = L4_3.button_w
              L3_3 = L3_3(L4_3)
              L4_3 = A0_2
              L5_3 = L4_3
              L4_3 = L4_3.show_task_drop
              L6_3 = L2_3._rewarded
              L6_3 = L6_3.drop
              L7_3 = L3_3
              L8_3 = L2_3._rewarded
              L9_3 = L1_3
              L10_3 = L6_2.def
              L10_3 = L10_3.reskin
              L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
              L4_3 = A0_2
              L5_3 = L4_3
              L4_3 = L4_3.update_animations
              L4_3(L5_3)
              L4_3 = A0_2
              L5_3 = L4_3
              L4_3 = L4_3.get_task_update_time
              L4_3(L5_3)
            end
          end
        end
        
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L18_1.click_item = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A1_2.place
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.lock_update
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = {}
    L2_3 = A1_2.complexity
    L1_3.complexity = L2_3
    L2_3 = A1_2.key
    L1_3.key = L2_3
    L2_3 = A1_2.is_donate
    L1_3.is_donate = L2_3
    L2_3 = L10_1.hike_assignments_take_task_reward
    L3_3 = {}
    L4_3 = A1_2.key
    L3_3.task_id = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.execute_drop
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L4_3 = L7_1.absolute_center
      L5_3 = A0_2.points
      L5_3 = L5_3[L0_3]
      L5_3 = L5_3.button_w
      L4_3 = L4_3(L5_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.show_task_drop
      L7_3 = L3_3
      L8_3 = L4_3
      L9_3 = L2_3
      L10_3 = L1_3
      L11_3 = A2_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_animations
      L5_3(L6_3)
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.unlock_update
    L6_3 = L0_3
    L4_3(L5_3, L6_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_content
  L3_2(L4_2)
end

L18_1.take_reward = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L7_2 = A1_2
  L6_2 = A1_2.get_locker
  L8_2 = "hike_points"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = images
    L7_2 = L7_2.icons
    L7_2 = L7_2.currency
    L8_2 = "hike_points_"
    L9_2 = A5_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "trophy_road_panel"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = {}
    L10_2 = application
    L10_2 = L10_2.size
    L10_2 = L10_2.width
    L10_2 = L10_2 / 2
    L11_2 = application
    L11_2 = L11_2.size
    L11_2 = L11_2.height
    L11_2 = L11_2 + 50
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "progress_container"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L10_2
    L11_2 = L10_2.findWidget
    L13_2 = "icon"
    L11_2 = L11_2(L12_2, L13_2)
    if L8_2 then
      L12_2 = {}
      L13_2 = L11_2.absoluteLeft
      L14_2 = L11_2.width
      L14_2 = L14_2 * 0.5
      L13_2 = L13_2 + L14_2
      L14_2 = L11_2.absoluteTop
      L15_2 = L11_2.height
      L15_2 = L15_2 * 0.5
      L14_2 = L14_2 + L15_2
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L9_2 = L12_2
    end
    L12_2 = A0_2.hike_points_label
    if L12_2 then
      L12_2 = L16_1.create_fireworks
      L13_2 = {}
      L14_2 = {}
      L15_2 = A2_2[1]
      L16_2 = A2_2[2]
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.start_pos = L14_2
      L13_2.end_pos = L9_2
      L13_2.icon = L7_2
      L13_2.modal = A0_2
      L14_2 = L6_2._diff
      L13_2.count = L14_2
      L13_2.skip_sound = true
      L13_2.locker = L6_2
      L14_2 = A0_2.hike_points_label
      L13_2.to_label = L14_2
      
      function L14_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.do_update_trophy_road
        L0_3(L1_3)
      end
      
      L13_2.on_end = L14_2
      L12_2(L13_2)
      L13_2 = A1_2
      L12_2 = A1_2.remove_locker
      L14_2 = L6_2
      L12_2(L13_2, L14_2)
    else
      L13_2 = L6_2
      L12_2 = L6_2.free
      L12_2(L13_2)
    end
  end
  L7_2 = 0
  L8_2 = 0
  L9_2 = pairs
  L10_2 = A3_2.rewards
  if not L10_2 then
    L10_2 = {}
  end
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L4_1.reward_type
    L15_2 = L15_2.festive_item
    if L14_2 == L15_2 then
      L7_2 = L7_2 + 1
      L8_2 = L13_2.id
    end
  end
  if 0 < L7_2 then
    L9_2 = L3_1.instance
    L10_2 = L9_2.model
    L10_2 = L10_2.actions
    L10_2 = L10_2.festive_event
    L11_2 = L10_2
    L10_2 = L10_2.get_last_active_def
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = {}
    end
    L11_2 = L10_2.reskin
    if not L11_2 then
      L11_2 = "halloween"
    end
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = "ui/guild/festive_event/element_item_drop.layout"
    L15_2 = ""
    L16_2 = A0_2.root
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = {}
    L14_2 = 51
    L15_2 = 51
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.size = L13_2
    L13_2 = {}
    L14_2 = A2_2[1]
    L15_2 = A2_2[2]
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.position = L13_2
    L13_2 = L8_1.fill_festive_element
    L14_2 = L12_2
    L15_2 = {}
    L15_2.reskin = L11_2
    L15_2.amount = L7_2
    if 1 < L7_2 then
      L16_2 = "elements_rnd"
      if L16_2 then
        goto lbl_140
      end
    end
    L16_2 = "element_"
    L17_2 = L8_2
    L16_2 = L16_2 .. L17_2
    ::lbl_140::
    L15_2.name = L16_2
    L16_2 = {}
    L16_2.visible = true
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = L7_1.widget_to_drop
    L14_2 = L12_2
    L13_2 = L13_2(L14_2)
    L14_2 = L7_1.drop_item
    L15_2 = L13_2
    L16_2 = A0_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = {}
  L9_2.mechanics = "hike_mission_complete"
  L10_2 = A4_2.complexity
  L9_2.k1 = L10_2
  L10_2 = A4_2.key
  L9_2.k2 = L10_2
  L10_2 = A4_2.is_donate
  L9_2.k3 = L10_2
  L10_2 = L15_1.stat_rewards
  L11_2 = A3_2.rewards
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L18_1.show_task_drop = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = A0_2.hike_points_label
  if not L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = pairs
  L3_2 = A0_2.hike_points_label
  L3_2 = L3_2._resource
  L3_2 = L3_2._lockers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.get_diff
    L7_2 = L7_2(L8_2)
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L18_1.get_locked_points = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.trophy_road_cache
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_locked_points
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.last_progress
  L3_2 = A0_2.trophy_road_cache
  L3_2 = L3_2.progress
  L3_2 = L3_2 - L1_2
  L4_2 = A0_2.trophy_road_cache
  L4_2 = L4_2.start
  L5_2 = A0_2.trophy_road_cache
  L5_2 = L5_2.finish
  L6_2 = A0_2._progress_thread
  if L6_2 then
    return
  end
  L6_2 = Sandbox
  L6_2 = L6_2.LuaThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = 1
    while true do
      L1_3 = L2_2
      L2_3 = L3_2
      if not (L1_3 < L2_3) then
        break
      end
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3()
      L1_3 = L2_2
      L1_3 = L1_3 + L0_3
      L2_2 = L1_3
      L1_3 = L2_2
      L2_3 = L3_2
      if L1_3 > L2_3 then
        L1_3 = L3_2
        L2_2 = L1_3
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.fill_trophy_progress
      L3_3 = L2_2
      L4_3 = L4_2
      L5_3 = L5_2
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    L1_3 = L2_2
    A0_2.last_progress = L1_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_trophy_road_panel
    L1_3(L2_3)
    A0_2._progress_thread = nil
  end
  
  L6_2 = L6_2(L7_2)
  A0_2._progress_thread = L6_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = A0_2._progress_thread
  L6_2(L7_2, L8_2)
end

L18_1.do_update_trophy_road = L22_1

function L22_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.locked_update
  L2_2[A1_2] = true
end

L18_1.lock_update = L22_1

function L22_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.locked_update
  L2_2[A1_2] = nil
end

L18_1.unlock_update = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2.locked_update
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L18_1.update_is_lock = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L0_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_popup = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
end

L18_1.drop_rewards = L22_1

function L22_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L18_1.lock = L22_1

function L22_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L18_1.unlock = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L18_1.show_chest_open = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.sb_popup
  if L1_2 then
    L1_2 = A0_2.sb_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = A0_2.hike_points_label
  if L1_2 then
    L1_2 = A0_2.hike_points_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.hike_points_label = nil
  end
  L1_2 = A0_2._outline_builder
  if L1_2 then
    L1_2 = A0_2._outline_builder
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._action_info
  if L2_2 then
    L2_2 = L13_1
    L4_2 = A0_2
    L3_2 = A0_2.get_reskin
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = "common"
    end
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L18_1.on_rules_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = nx
  L1_2 = L1_2.DelayedImageWidget
  if L1_2 then
    L1_2 = {}
    L1_2.preload_delayed = true
    L1_2.delegate = nil
    L2_2 = L17_1
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = L3_1.instance
    L4_2 = L3_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.festive_event
    L5_2 = L4_2
    L4_2 = L4_2.get_last_active_def
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = L4_2.reskin
    if not L5_2 then
      L5_2 = "halloween"
    end
    L6_2 = 1
    L7_2 = 6
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = L2_2
      L10_2 = L2_2.add_image
      L12_2 = "gamedata/art/festive_event/"
      L13_2 = L5_2
      L14_2 = "/element_"
      L15_2 = L9_2
      L16_2 = ".nxi"
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      L10_2(L11_2, L12_2)
    end
    L7_2 = L2_2
    L6_2 = L2_2.add_image
    L8_2 = "gamedata/art/festive_event/"
    L9_2 = L5_2
    L10_2 = "/elements_rnd.nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_back_animation_reskin
    L6_2 = L6_2(L7_2)
    L7_2 = 1
    L8_2 = L5_1.hike_event_settings
    L8_2 = L8_2.assignments_max_place
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L19_1[L10_2]
      L13_2 = L2_2
      L12_2 = L2_2.add_image
      L14_2 = "gamedata/art/hike_event/buildings/"
      L15_2 = L6_2
      L16_2 = "/"
      L17_2 = L11_2.image
      L18_2 = ".nxi"
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
      L12_2(L13_2, L14_2)
    end
    L8_2 = L2_2
    L7_2 = L2_2.start_iterate_loader
    L7_2(L8_2)
    A0_2._resources_loader = L2_2
  end
end

L18_1.preload_art = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2._resources_loader
  L1_2 = not L1_2
  return L1_2
end

L18_1.resources_loaded = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_loader
  if L2_2 then
    L2_2 = A0_2._resources_loader
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A0_2._resources_loader = nil
    else
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L18_1.process_load_resources = L22_1
return L18_1
