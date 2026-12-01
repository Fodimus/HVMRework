local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.building_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.chest"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = 0.4

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = L9_1
  L5_2 = 120 * L5_2
  L6_2 = L9_1
  L6_2 = 120 * L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.full_size = L4_2
  L4_2 = A2_2.chapter_id
  L5_2 = A2_2.level
  L6_2 = L2_1.chapters
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  L7_2 = L6_2.levels
  L7_2 = L7_2.by_level
  L7_2 = L7_2[L5_2]
  L8_2 = L7_2.chest_type
  L9_2 = L2_1.campaign_map
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L4_2]
  L9_2 = L9_2.position
  L10_2 = {}
  L10_2.chapter_id = L4_2
  L10_2.hardness = L5_2
  L11_2 = {}
  L12_2 = L9_2.x
  L13_2 = A3_2.x
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 + 8
  L11_2.x = L12_2
  L12_2 = L9_2.y
  L13_2 = A3_2.y
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 - 50
  L11_2.y = L12_2
  L10_2.position = L11_2
  L10_2.chest_type = L8_2
  L10_2.order = 100500
  A0_2._chest_def = L10_2
  L10_2 = L8_1.baseclass
  L10_2 = L10_2._init
  L11_2 = A0_2
  L12_2 = A0_2._chest_def
  L13_2 = A1_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = Sandbox
  L10_2 = L10_2.Container
  L10_2 = L10_2()
  A0_2._top_container = L10_2
  L10_2 = A0_2._top_container
  L11_2 = L10_2
  L10_2 = L10_2.SetTransformModificator
  L12_2 = A0_2._container
  L13_2 = L12_2
  L12_2 = L12_2.GetTransformModificator
  L12_2, L13_2 = L12_2(L13_2)
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2._top_container
  L11_2 = L10_2
  L10_2 = L10_2.SetColorModificator
  L12_2 = A0_2._container
  L13_2 = L12_2
  L12_2 = L12_2.GetColorModificator
  L12_2, L13_2 = L12_2(L13_2)
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = {}
  A0_2._chest = L10_2
end

L8_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.ColorizedSprite
  L1_2 = L1_2()
  A0_2._sprite = L1_2
  L1_2 = A0_2._top_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._sprite
  L1_2(L2_2, L3_2)
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.load_visual = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.anim
  if not L1_2 then
    L1_2 = A0_2._chest
    L2_2 = L3_1
    L2_2 = L2_2()
    L1_2.anim = L2_2
    L1_2 = A0_2._chest
    L2_2 = Sandbox
    L2_2 = L2_2.ThreadsMgr
    L2_2 = L2_2()
    L1_2.thread = L2_2
    L1_2 = A0_2.map
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    L3_2 = A0_2._chest
    L3_2 = L3_2.thread
    L1_2(L2_2, L3_2)
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[campaign]"
  L3_2 = "show chest for chapter"
  L4_2 = A0_2._chest_def
  L4_2 = L4_2.chapter_id
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._chest
  L2_2 = A0_2._chest_def
  L2_2 = L2_2.chest_type
  L1_2.type = L2_2
  L1_2 = A0_2._chest
  L2_2 = A0_2._chest_def
  L2_2 = L2_2.chapter_id
  L1_2.chapter_id = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_position
  L1_2(L2_2)
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L3_2 = A0_2._chest
  L4_2 = L4_1.play_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/scenes/spaceport/platform.nxa"
  L5_2.scale = 1
  L5_2.mix = 0
  L5_2.container = L2_2
  L6_2 = A0_2._chest
  L6_2 = L6_2.thread
  L5_2.thread = L6_2
  L5_2.dnt_remove = true
  L6_2 = {}
  L7_2 = "Loop"
  L6_2[1] = L7_2
  L5_2.play = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.platform = L4_2
  L3_2 = A0_2._chest
  L3_2 = L3_2.anim
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = {}
  L6_2 = A0_2._chest
  L6_2 = L6_2.thread
  L5_2.thread = L6_2
  L6_2 = A0_2._chest
  L6_2 = L6_2.type
  L5_2.type = L6_2
  L6_2 = L9_1
  L5_2.scale = L6_2
  L5_2.container = L1_2
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.pi
  L4_2 = -L4_2
  L4_2 = L4_2 * 0.5
  L3_2.Angle = L4_2
  L3_2 = A0_2._top_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L3_2 = A0_2._chest
  L3_2 = L3_2.platform
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.SetAttachement
  L5_2 = "chest"
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._chest
  L3_2 = L3_2.anim
  L4_2 = L3_2
  L3_2 = L3_2.play
  L5_2 = "chest_ready"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.show_chest = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._chest
  L2_2 = L2_2.anim
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = A1_2.x
  L4_2 = A1_2.y
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GlobalToLocal
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.full_size
  L4_2 = L4_2[1]
  L4_2 = L4_2 * 0.5
  L5_2 = A0_2.full_size
  L5_2 = L5_2[2]
  L5_2 = L5_2 * 0.5
  L6_2 = L3_2.x
  L7_2 = -L4_2
  L6_2 = L6_2 >= L7_2
  return L6_2
end

L8_1.check_touch = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.type
  if not L1_2 then
    return
  end
  L1_2 = L5_1.current_scene
  if L1_2 then
    L1_2 = L5_1.current_scene
    L1_2 = L1_2.gui
    if L1_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L1_2 = A0_2.popup
  if not L1_2 then
    L1_2 = L6_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = L5_1.current_scene
    L6_2 = L6_2.gui
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.popup = L1_2
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.get_view_offset
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._chest_def
  L2_2 = L2_2.position
  L2_2 = L2_2.x
  L3_2 = L1_2.x
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.map
  L3_2 = L3_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2._chest_def
  L3_2 = L3_2.position
  L3_2 = L3_2.y
  L4_2 = L1_2.y
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2.map
  L4_2 = L4_2.scale
  L3_2 = L3_2 * L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntRect
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = L2_2
  L8_2 = A0_2.full_size
  L8_2 = L8_2[2]
  L8_2 = L3_2 + L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2.popup
  L6_2 = L5_2
  L5_2 = L5_2.get_baloon_pos
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.popup
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = L5_2
  L9_2 = TRSTR
  L9_2 = L9_2["campaign_task.chest_descr"]
  L10_2 = nil
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L8_1.on_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.anim
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.show_chest
    L1_2(L2_2)
  end
end

L8_1.update_visual = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.anim
  if L1_2 then
    L1_2 = A0_2._chest
    L1_2 = L1_2.anim
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    L1_2 = A0_2._chest
    L1_2.anim = nil
    L1_2 = A0_2._chest
    L1_2.type = nil
    L1_2 = A0_2._chest
    L1_2.chapter_id = nil
  end
  L1_2 = A0_2._chest
  L1_2 = L1_2.platform
  if L1_2 then
    L1_2 = A0_2._chest
    L1_2 = L1_2.platform
    L2_2 = L1_2
    L1_2 = L1_2.stop
    L1_2(L2_2)
    L1_2 = A0_2._chest
    L1_2.platform = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.destroy_chest
  L1_2(L2_2)
end

L8_1.discard = L10_1

function L10_1(A0_2)
  local L1_2
end

L8_1.add_label = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.thread
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = 0.5
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.GetColorModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1.build_sequency
  L4_2 = {}
  L4_2.processor = nil
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerAlpha
  L9_2 = L2_2
  L8_2 = L8_2(L9_2)
  L7_2.Begin = 0.05
  L7_2.End = 1
  L7_2[1] = L8_2
  L6_2[1] = L7_2
  L5_2.time = L1_2
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._chest
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
end

L8_1.show_appear = L10_1
return L8_1
