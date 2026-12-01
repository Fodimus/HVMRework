local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.building_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.chest"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L9_1 = "pve_bosses"
L10_1 = 0.5

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = 58
  L4_2 = 86
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.icon_size = L2_2
  L2_2 = {}
  L3_2 = 6
  L4_2 = -81
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.clock_offset = L2_2
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 35
  A0_2.label_offset = L2_2
  A0_2.icon_scale = 2.25
  L2_2 = {}
  L3_2 = A0_2.icon_size
  L3_2 = L3_2[1]
  L4_2 = A0_2.icon_scale
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.icon_size
  L4_2 = L4_2[2]
  L5_2 = A0_2.icon_scale
  L4_2 = L4_2 * L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.full_size = L2_2
  L2_2 = {}
  L3_2 = {}
  L3_2.x = 0
  L3_2.y = 0
  L2_2.position = L3_2
  L3_2 = {}
  L4_2 = L9_1
  L3_2[1] = L4_2
  L2_2.unlock = L3_2
  L2_2.order = 100500
  A0_2._boss_def = L2_2
  L2_2 = {}
  A0_2._boss_data = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A0_2._boss_def
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2._top_container = L2_2
  L2_2 = A0_2._top_container
  L3_2 = L2_2
  L2_2 = L2_2.SetTransformModificator
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._top_container
  L3_2 = L2_2
  L2_2 = L2_2.SetColorModificator
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.GetColorModificator
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._top_container
  A0_2._labels_container = L2_2
  L2_2 = {}
  A0_2._rendered = L2_2
  L2_2 = {}
  A0_2._chest = L2_2
end

L8_1._init = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2._chest
  L3_2 = L3_2.type
  L4_2 = A1_2.type
  if L3_2 == L4_2 then
    L3_2 = A0_2._chest
    L3_2 = L3_2.boss_id
    if L3_2 == A2_2 then
      return
    end
  end
  L3_2 = A0_2._chest
  L3_2 = L3_2.anim
  if not L3_2 then
    L3_2 = A0_2._chest
    L4_2 = L6_1
    L4_2 = L4_2()
    L3_2.anim = L4_2
    L3_2 = A0_2._chest
    L4_2 = Sandbox
    L4_2 = L4_2.ThreadsMgr
    L4_2 = L4_2()
    L3_2.thread = L4_2
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[boss]"
  L5_2 = "show chest"
  L6_2 = A1_2.type
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._chest
  L4_2 = A1_2.type
  L3_2.type = L4_2
  L3_2 = A0_2._chest
  L3_2.boss_id = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_position
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.bosses
  L5_2 = L5_2[A2_2]
  L5_2 = L5_2.chapter
  L3_2(L4_2, L5_2)
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L5_2 = A0_2._chest
  L6_2 = L7_1.play_skeleton_animation
  L7_2 = {}
  L7_2.skelet = "/images/scenes/spaceport/platform.nxa"
  L7_2.scale = 1
  L7_2.mix = 0
  L7_2.container = L4_2
  L8_2 = A0_2._chest
  L8_2 = L8_2.thread
  L7_2.thread = L8_2
  L7_2.dnt_remove = true
  L8_2 = {}
  L9_2 = "Loop"
  L8_2[1] = L9_2
  L7_2.play = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.platform = L6_2
  L5_2 = A0_2._chest
  L5_2 = L5_2.anim
  L6_2 = L5_2
  L5_2 = L5_2.load
  L7_2 = {}
  L8_2 = A0_2._chest
  L8_2 = L8_2.thread
  L7_2.thread = L8_2
  L8_2 = A1_2.type
  L7_2.type = L8_2
  L8_2 = L10_1
  L7_2.scale = L8_2
  L7_2.container = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = Sandbox
  L5_2 = L5_2.modules
  L5_2 = L5_2.spine
  if L5_2 then
    L6_2 = L3_2
    L5_2 = L3_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = math
    L6_2 = L6_2.pi
    L6_2 = -L6_2
    L6_2 = L6_2 * 0.5
    L5_2.Angle = L6_2
  else
    L6_2 = L3_2
    L5_2 = L3_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = math
    L6_2 = L6_2.pi
    L6_2 = L6_2 * 0.5
    L5_2.Angle = L6_2
  end
  L5_2 = A0_2._top_container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = 0
  L8_2 = 50
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = A0_2._chest
  L5_2 = L5_2.platform
  L5_2 = L5_2.object
  L6_2 = L5_2
  L5_2 = L5_2.SetAttachement
  L7_2 = "chest"
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._chest
  L5_2 = L5_2.anim
  L6_2 = L5_2
  L5_2 = L5_2.play
  L7_2 = "chest_ready"
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
end

L8_1.show_chest = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.anim
  return L1_2
end

L8_1.get_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 or A1_2 == 0 then
    L2_2 = L4_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.stages
    L3_2 = L2_2
    L2_2 = L2_2.get_current_chapter
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
  end
  L2_2 = L3_1.campaign_map
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.boss_position
  L3_2 = A0_2._boss_def
  L3_2 = L3_2.position
  L4_2 = L2_2.x
  L3_2.x = L4_2
  L3_2 = A0_2._boss_def
  L3_2 = L3_2.position
  L4_2 = L2_2.y
  L3_2.y = L4_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.update_position
  L4_2 = A0_2
  L3_2(L4_2)
end

L8_1.update_position = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["pve_boss.level"]
  L5_2 = A0_2._boss_data
  L5_2 = L5_2.level
  L3_2.lvl = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L8_1.get_name = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._renderer
  L1_2 = A0_2._renderer
  L1_2 = L1_2._icon
  L1_2 = not L1_2 or L1_2
  L2_2 = A0_2._renderer
  if not L2_2 then
    L2_2 = require
    L3_2 = "ui.campaign_boss_renderer"
    L2_2 = L2_2(L3_2)
    L3_2 = {}
    L4_2 = A0_2._boss_data
    L3_2.boss_data = L4_2
    L4_2 = {}
    L5_2 = A0_2.icon_size
    L5_2 = L5_2[1]
    L6_2 = A0_2.icon_size
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.size = L4_2
    L4_2 = A0_2.icon_scale
    L3_2.scale = L4_2
    L3_2.layout = "ui/campaign/boss_icon.layout"
    L4_2 = L2_2
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.attach_sprite
    L7_2 = A0_2._sprite
    L5_2(L6_2, L7_2)
    A0_2._renderer = L4_2
  end
  if L1_2 then
    L2_2 = A0_2._renderer
    L3_2 = L2_2
    L2_2 = L2_2.start
    L4_2 = A0_2.map
    L4_2 = L4_2.thread
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._rendered
  L3_2 = A0_2._boss_data
  L3_2 = L3_2.icon
  L2_2.icon = L3_2
  L2_2 = A0_2._rendered
  L3_2 = A0_2._boss_data
  L3_2 = L3_2.level
  L2_2.level = L3_2
  L2_2 = A0_2._rendered
  L3_2 = A0_2._boss_data
  L3_2 = L3_2.progress
  L2_2.progress = L3_2
  L2_2 = A0_2.lbl
  L4_2 = A0_2
  L3_2 = A0_2.get_name
  L5_2 = true
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Text = L3_2
end

L8_1.rerender = L11_1

function L11_1(A0_2)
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
  L2_2 = A0_2
  L1_2 = A0_2.add_clock
  L1_2(L2_2)
end

L8_1.load_visual = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.is_boss_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2._chest
    L2_2 = L2_2.anim
    if not L2_2 then
      L2_2 = false
      return L2_2
    end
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

L8_1.check_touch = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._chest
  L1_2 = L1_2.type
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.open_boss_chest
    L3_2 = A0_2._chest
    L1_2(L2_2, L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.is_boss_visible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.map
      L2_2 = L1_2
      L1_2 = L1_2.start_boss
      L3_2 = A0_2._boss_data
      L1_2(L2_2, L3_2)
    end
  end
end

L8_1.on_click = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_label_metrics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.label_offset
  L1_2.origin = L2_2
  return L1_2
end

L8_1.get_label_metrics = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = fonts
  L1_2 = L1_2.ng_main_8_ns
  L2_2 = L1_2.Height
  L3_2 = L1_2.Baseline
  L5_2 = A0_2
  L4_2 = A0_2.get_label_metrics
  L4_2 = L4_2(L5_2)
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L6_2 = A0_2.clock_offset
  L5_2.Translate = L6_2
  L6_2 = L4_2.scale
  L5_2.Scale = L6_2
  L5_2.Order = 1
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.TextBox
  L8_2 = L8_2()
  L7_2.Font = L1_2
  L9_2 = Sandbox
  L9_2 = L9_2.FontAlign
  L9_2 = L9_2.ALIGN_CENTER
  L7_2.Align = L9_2
  L9_2 = {}
  L10_2 = 0
  L11_2 = -L2_2
  L11_2 = L11_2 / 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L7_2.Text = ""
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  A0_2.clock = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.AddObject
  L8_2 = A0_2.clock
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._labels_container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L8_1.add_clock = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.set_object_image_visible
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._label
  if L2_2 then
    L2_2 = A0_2._label
    L2_2.Visible = A1_2
  end
  L2_2 = A0_2.clock
  if L2_2 then
    L2_2 = A0_2.clock
    L2_2.Visible = A1_2
  end
  L2_2 = A0_2.lbl_bg
  if L2_2 then
    L2_2 = A0_2.lbl_bg
    L2_2.Visible = A1_2
  end
end

L8_1.set_object_image_visible = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._sprite
  if L1_2 then
    L1_2 = A0_2._sprite
    L1_2 = L1_2.Visible
  end
  return L1_2
end

L8_1.is_boss_visible = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._chest
  L2_2 = L2_2.thread
  if L2_2 then
    L2_2 = A0_2._chest
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_boss_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2._label
  if L2_2 then
    L2_2 = A0_2.clock
    if L2_2 then
      goto lbl_27
    end
  end
  do return end
  ::lbl_27::
  L2_2 = A0_2._boss_data
  if L2_2 then
    L2_2 = A0_2._boss_data
    L2_2 = L2_2.stop_time
    if L2_2 then
      L2_2 = L4_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.server_time
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2._boss_data
      L3_2 = L3_2.stop_time
      L3_2 = L3_2 - L2_2
      if L3_2 < 0 then
        L5_2 = A0_2
        L4_2 = A0_2.update_visual
        L4_2(L5_2)
      else
        L4_2 = A0_2.clock
        L5_2 = L1_1.timediff_tostring
        L6_2 = L3_2
        L5_2 = L5_2(L6_2)
        L4_2.Text = L5_2
      end
  end
  else
    L2_2 = A0_2.clock
    L2_2.Text = ""
  end
end

L8_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.instance
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.bosses
  L3_2 = L2_2
  L2_2 = L2_2.is_available
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  if not L2_2 then
    L4_2 = A0_2._boss_data
    L4_2.level = nil
    L5_2 = A0_2
    L4_2 = A0_2.set_object_image_visible
    L6_2 = false
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = L1_2.model
  L4_2 = L4_2.bosses
  L5_2 = L4_2
  L4_2 = L4_2.has_chest
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_chest
    L8_2 = L4_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.set_object_image_visible
    L8_2 = false
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = A0_2._chest
  L6_2 = L6_2.anim
  if L6_2 then
    L6_2 = A0_2._chest
    L6_2 = L6_2.anim
    L7_2 = L6_2
    L6_2 = L6_2.destroy
    L6_2(L7_2)
    L6_2 = A0_2._chest
    L6_2.anim = nil
    L6_2 = A0_2._chest
    L6_2.type = nil
    L6_2 = A0_2._chest
    L6_2.boss_id = nil
  end
  L6_2 = A0_2._chest
  L6_2 = L6_2.platform
  if L6_2 then
    L6_2 = A0_2._chest
    L6_2 = L6_2.platform
    L7_2 = L6_2
    L6_2 = L6_2.stop
    L6_2(L7_2)
    L6_2 = A0_2._chest
    L6_2.platform = nil
  end
  L6_2 = L1_2.model
  L6_2 = L6_2.bosses
  L7_2 = L6_2
  L6_2 = L6_2.get_active
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2._boss_data
    L7_2.level = nil
    L8_2 = A0_2
    L7_2 = A0_2.set_object_image_visible
    L9_2 = false
    L7_2(L8_2, L9_2)
    return
  end
  if not L6_2 then
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.update_position
  L9_2 = L6_2.chapter
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.set_object_image_visible
  L9_2 = true
  L7_2(L8_2, L9_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "pve_boss"
  L10_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L9_2 = L6_2.def
  L9_2 = L9_2.id
  L8_2.id = L9_2
  L9_2 = L6_2.def
  L8_2.def = L9_2
  L9_2 = L6_2.def
  L9_2 = L9_2.name
  L8_2.name = L9_2
  L9_2 = L6_2.def
  L9_2 = L9_2.icon
  L8_2.icon = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.get_level
  L9_2 = L9_2(L10_2)
  L8_2.level = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.get_progress
  L9_2 = L9_2(L10_2)
  L8_2.progress = L9_2
  L9_2 = L7_2.end_at
  L8_2.stop_time = L9_2
  A0_2._boss_data = L8_2
  L8_2 = A0_2._boss_data
  L9_2 = A0_2._boss_data
  L11_2 = L6_2
  L10_2 = L6_2.get_level_progress
  L10_2, L11_2 = L10_2(L11_2)
  L9_2.max_try = L11_2
  L8_2.curr_try = L10_2
  L8_2 = A0_2._rendered
  L8_2 = L8_2.icon
  L9_2 = A0_2._boss_data
  L9_2 = L9_2.icon
  if L8_2 == L9_2 then
    L8_2 = A0_2._rendered
    L8_2 = L8_2.level
    L9_2 = A0_2._boss_data
    L9_2 = L9_2.level
    if L8_2 == L9_2 then
      L8_2 = A0_2._rendered
      L8_2 = L8_2.progress
      L9_2 = A0_2._boss_data
      L9_2 = L9_2.progress
      if L8_2 == L9_2 then
        goto lbl_130
      end
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.rerender
  L8_2(L9_2)
  ::lbl_130::
end

L8_1.update_visual = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._top_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2._renderer
  if L1_2 then
    L1_2 = A0_2._renderer
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.destroy_boss
  L1_2(L2_2)
end

L8_1.destroy = L11_1
return L8_1
