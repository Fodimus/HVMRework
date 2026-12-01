local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_info_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "eq_arena_league_change"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/equality_arena/league_change.layout"
  L2_2 = A1_2.old_rank
  A0_2.old_rank = L2_2
  L2_2 = A1_2.old_league
  A0_2.old_league = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = "eq_arena"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.load_anim
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "icon_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L1_2.object = L2_2
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L1_2.width
  L5_2 = L5_2 / 2
  L6_2 = L1_2.height
  L6_2 = L6_2 / 2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L4_2 = L4_1.create_delayed_container
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L8_1.load_skeleton_animation
  L6_2 = {}
  L6_2.skelet = "/images/animations/eq_arena_shine.nxa"
  L6_2.shared = true
  L6_2.scale = 0.5
  L5_2 = L5_2(L6_2)
  A0_2._shine_skeleton = L5_2
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = A0_2._shine_skeleton
  L7_2 = L7_2.controller
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.AddObject
  L7_2 = A0_2._shine_skeleton
  L7_2 = L7_2.container
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = 0
  L8_2 = 20
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Translate = L6_2
  L6_2 = L4_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L8_1.load_skeleton_animation
  L8_2 = {}
  L8_2.skelet = "/images/animations/eq_arena_icon.nxa"
  L8_2.scale = 0.4
  L7_2 = L7_2(L8_2)
  A0_2._icon_skeleton = L7_2
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = A0_2._icon_skeleton
  L9_2 = L9_2.controller
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = A0_2._icon_skeleton
  L9_2 = L9_2.container
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._icon_skeleton
  L7_2 = L7_2.object
  L8_2 = L7_2
  L7_2 = L7_2.RemoveAttachement
  L9_2 = "icon_pace_next"
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._icon_skeleton
  L7_2 = L7_2.object
  L8_2 = L7_2
  L7_2 = L7_2.RemoveAttachement
  L9_2 = "icon_pace_our"
  L7_2(L8_2, L9_2)
  L8_2 = L2_2
  L7_2 = L2_2.AddObject
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L8_2 = L2_2
  L7_2 = L2_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

L9_1.load_anim = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = "league_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  if A0_2 and 1 < A1_2 then
    L3_2 = L2_2
    L4_2 = "_"
    L5_2 = A0_2
    L2_2 = L3_2 .. L4_2 .. L5_2
  end
  return L2_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.equality_arena
  L3_2 = L1_2
  L2_2 = L1_2.get_step
  L2_2, L3_2 = L2_2(L3_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_current_league
  L4_2 = L4_2(L5_2)
  A0_2.league = L4_2
  L4_2 = L3_2.league_rank
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.equality_arena_map
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.get_reward_def
  L6_2 = L6_2(L7_2)
  while not L6_2 do
    L7_2 = L3_2.league
    L8_2 = A0_2.league
    if L7_2 ~= L8_2 then
      break
    end
    L7_2 = L3_2.league_rank
    if L7_2 ~= L4_2 then
      break
    end
    L2_2 = L2_2 - 1
    L7_2 = L7_1.eq_arena_map
    L7_2 = L7_2.by_id
    L3_2 = L7_2[L2_2]
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.equality_arena_map
    L8_2 = L7_2
    L7_2 = L7_2.get
    L9_2 = L3_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L5_2 = L7_2
    L8_2 = L5_2
    L7_2 = L5_2.get_reward_def
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_reward
  L7_2 = L7_2(L8_2)
  A0_2.reward = L7_2
  A0_2.step = L2_2
  L7_2 = L10_1
  L8_2 = L4_2
  L9_2 = A0_2.league
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.icon_name = L7_2
  L7_2 = L10_1
  L8_2 = A0_2.old_rank
  L9_2 = A0_2.old_league
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.old_icon_name = L7_2
  L7_2 = A0_2.league
  L8_2 = A0_2.old_league
  if L7_2 == L8_2 then
    L7_2 = "transition_"
    L8_2 = A0_2.league
    L7_2 = L7_2 .. L8_2
    A0_2.shine_anim = L7_2
  else
    L7_2 = "transition_"
    L8_2 = A0_2.old_league
    L9_2 = "_to_"
    L10_2 = A0_2.league
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    A0_2.shine_anim = L7_2
  end
  L7_2 = "idle_"
  L8_2 = A0_2.league
  L7_2 = L7_2 .. L8_2
  A0_2.shine_anim_add = L7_2
end

L9_1.fill_data = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/eq_arena/leagues/"
  L4_2 = A0_2.icon_name
  L5_2 = ".nxi"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.new_container = L2_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.Sprite
  L4_2 = L4_2()
  L3_2.Image = L1_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.new_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.new_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = -150
  L6_2 = -150
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/eq_arena/leagues/"
  L7_2 = A0_2.old_icon_name
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L5_2 = L5_2(L6_2)
  A0_2.old_container = L5_2
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.Sprite
  L7_2 = L7_2()
  L6_2.Image = L4_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.old_container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.old_container
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = -150
  L9_2 = -150
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.Translate = L7_2
  L7_2 = A0_2._icon_skeleton
  L7_2 = L7_2.object
  L8_2 = L7_2
  L7_2 = L7_2.SetAttachement
  L9_2 = "icon_pace_our"
  L10_2 = A0_2.old_container
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2._icon_skeleton
  L7_2 = L7_2.controller
  L8_2 = L7_2
  L7_2 = L7_2.StartAnimation
  L9_2 = "idle"
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2._shine_skeleton
  L7_2 = L7_2.controller
  L8_2 = L7_2
  L7_2 = L7_2.StartAnimation
  L9_2 = A0_2.shine_anim
  L10_2 = 1
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2._shine_skeleton
  L7_2 = L7_2.controller
  L8_2 = L7_2
  L7_2 = L7_2.AddAnimation
  L9_2 = A0_2.shine_anim_add
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L9_2 = "eq_arena.league."
  L10_2 = A0_2.league
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.reward
  if L8_2 then
    L7_2.visible = true
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/treasure/reward_empty.layout"
    L11_2 = ""
    L12_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 60
    L11_2 = 60
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L9_2 = L3_1.instance
    L9_2 = L9_2.equality_arena
    L10_2 = L9_2
    L9_2 = L9_2.parse_reward
    L11_2 = A0_2.reward
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L2_1.fill_event_reward
    L11_2 = L8_2
    L12_2 = L9_2
    L13_2 = {}
    L13_2.is_mini = nil
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
    if L11_2 then
      A0_2.reward_layout = L11_2
      L12_2 = L4_1.setup_button_click
      L13_2 = L8_2
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = L5_1.get_reward_info
        L2_3 = L9_2
        L1_3 = L1_3(L2_3)
        L2_3 = A0_2.sb_popup
        L3_3 = L2_3
        L2_3 = L2_3.update_info
        L4_3 = L1_3
        L2_3(L3_3, L4_3)
        L2_3 = A0_2.sb_popup
        L2_3 = L2_3.root
        L3_3 = L2_3
        L2_3 = L2_3.show_on_widget
        L4_3 = A0_3
        L2_3(L3_3, L4_3)
      end
      
      L12_2(L13_2, L14_2)
    end
  else
    L7_2.visible = false
  end
  L9_2 = A0_2
  L8_2 = A0_2.show_icon_anim
  L8_2(L9_2)
end

L9_1.setup_window = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    A0_2._lock = true
    L0_3 = A0_2._icon_skeleton
    L0_3 = L0_3.object
    L1_3 = L0_3
    L0_3 = L0_3.SetAttachement
    L2_3 = "icon_pace_next"
    L3_3 = A0_2.new_container
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2._icon_skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.StartAnimation
    L2_3 = "transition"
    L3_3 = 1
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2._icon_skeleton
    L0_3 = L0_3.object
    L1_3 = L0_3
    L0_3 = L0_3.RemoveAttachement
    L2_3 = "icon_pace_our"
    L0_3(L1_3, L2_3)
    L0_3 = A0_2._icon_skeleton
    L0_3 = L0_3.object
    L1_3 = L0_3
    L0_3 = L0_3.SetAttachement
    L2_3 = "icon_pace_our"
    L3_3 = A0_2.new_container
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2._icon_skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.AddAnimation
    L2_3 = "idle"
    L3_3 = 0
    L0_3(L1_3, L2_3, L3_3)
    A0_2._lock = false
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.show_icon_anim = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._lock
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.collect_reward
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L9_1.on_ok_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.reward
  if not L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.equality_arena
  L2_2 = L1_2
  L1_2 = L1_2.take_progress_reward
  L3_2 = A0_2.step
  L4_2 = A0_2.reward
  L5_2 = A0_2.reward_layout
  L6_2 = A0_2.thread
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.reward = nil
end

L9_1.collect_reward = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.sb_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L11_1
return L9_1
