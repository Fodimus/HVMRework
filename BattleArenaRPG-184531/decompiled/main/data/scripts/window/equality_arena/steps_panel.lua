local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.icon"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = 9
L7_1 = 20
L8_1 = 0.2

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2.root = A1_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "steps_panel"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.panel = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "next_step_panel"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.next_panel = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "anim_league"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.next_league = L4_2
  L4_2 = A0_2.next_league
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "anim_league_icon"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.anim_league_icon = L4_2
  A0_2.scene = A2_2
  L4_2 = {}
  A0_2.steps = L4_2
  A0_2.next_step = nil
  A0_2.new_step = A3_2
end

L5_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = 0.5
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_step
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.equality_arena
  L5_2 = L5_2.fill_steps_list
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = #L5_2
  L6_2 = L5_2[L6_2]
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.id
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L2_1.eq_arena_map
  L8_2 = L8_2.by_id
  L9_2 = L7_2 + 1
  L8_2 = L8_2[L9_2]
  L10_2 = A0_2
  L9_2 = A0_2.draw
  L11_2 = L5_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  if L4_2 then
    L9_2 = L4_2.league
    if L9_2 == 1 then
      L9_2 = A0_2.root
      L9_2.visible = false
    end
  end
  if A1_2 then
    L2_2 = 1
    L10_2 = A0_2
    L9_2 = A0_2.appear_anim
    L11_2 = 0.3
    L9_2(L10_2, L11_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.show_new_step
  L11_2 = L2_2
  L9_2(L10_2, L11_2)
end

L5_1.fill = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.eq_arena_map
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L3_2 = L8_2.id
  end
  L4_2 = L2_1.eq_arena_map
  L4_2 = L4_2.by_id
  L5_2 = L3_2 + 1
  L4_2 = L4_2[L5_2]
  L6_2 = A0_2
  L5_2 = A0_2.draw
  L7_2 = L2_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.show_change_anim
  L5_2(L6_2)
end

L5_1.restore = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = #A1_2
  L4_2 = L6_1
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 + 6
  L4_2 = A0_2.panel
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2.panel
  L6_2 = L6_2.width
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L4_2 = L3_2
  if A2_2 then
    L5_2 = A0_2.next_panel
    L5_2.visible = true
    L5_2 = A1_2[1]
    L6_2 = L5_2.league
    L7_2 = L5_2.league_rank
    L8_2 = 0
    L9_2 = A2_2.league
    if L9_2 == L6_2 then
      L9_2 = A2_2.league_rank
      if L9_2 == L7_2 then
        goto lbl_52
      end
    end
    L9_2 = A0_2.next_league
    L9_2.visible = true
    L9_2 = A0_2.next_league
    L9_2 = L9_2.height
    L8_2 = L9_2 - 2
    L9_2 = L1_1.instance
    L9_2 = L9_2.equality_arena
    L9_2 = L9_2.fill_league_icon_name
    L10_2 = A2_2
    L11_2 = nil
    L12_2 = nil
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = A0_2.anim_league_icon
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/eq_arena/leagues/"
    L14_2 = L9_2
    L15_2 = ".nxi"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.image = L11_2
    L10_2 = A0_2.anim_league_icon
    L10_2.colour = "#969696"
    goto lbl_56
    ::lbl_52::
    L9_2 = A0_2.next_league
    L9_2.visible = false
    L9_2 = A0_2.anim_league_icon
    L9_2.image = nil
    ::lbl_56::
    L9_2 = A0_2.next_panel
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = A0_2.next_panel
    L11_2 = L11_2.width
    L12_2 = L6_1
    L12_2 = L12_2 + 6
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L9_2 = A0_2.next_panel
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = A0_2.next_panel
    L11_2 = L11_2.left
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L9_2 = A0_2.next_panel
    L9_2 = L9_2.height
    L9_2 = L8_2 + L9_2
    L9_2 = L9_2 - 2
    L4_2 = L4_2 + L9_2
    L10_2 = A0_2.panel
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = A0_2.panel
    L12_2 = L12_2.left
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
  else
    L5_2 = A0_2.next_panel
    L5_2.visible = false
  end
  L5_2 = A0_2.root
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.root
  L7_2 = L7_2.width
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.create_steps
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L5_1.draw = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.equality_arena_map
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "steps_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = {}
  A0_2.steps = L5_2
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2.height
    L10_2 = L10_2 - 4
    L11_2 = L6_1
    L11_2 = L8_2 * L11_2
    L10_2 = L10_2 - L11_2
    L12_2 = L3_2
    L11_2 = L3_2.get
    L13_2 = L9_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L5_1.create_steps_widget
    L13_2 = L4_2
    L14_2 = L10_2
    L15_2 = L9_2
    L16_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.steps
    L15_2 = {}
    L16_2 = L9_2.id
    L15_2.id = L16_2
    L15_2.cont = L12_2
    L13_2(L14_2, L15_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "next_step_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  if A2_2 then
    L7_2 = L3_2
    L6_2 = L3_2.get
    L8_2 = A2_2.id
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.create_steps_widget
    L8_2 = L5_2
    L9_2 = 0
    L10_2 = A2_2
    L11_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    A0_2.next_step = L7_2
  end
end

L5_1.create_steps = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.createWidgetS
  L6_2 = MyGUI
  L6_2 = L6_2.WidgetStyle
  L6_2 = L6_2.Overlapped
  L7_2 = "AnimatedWidget"
  L8_2 = "PanelEmpty"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = A1_2
  L12_2 = L7_1
  L13_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = ""
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2.inheritsPick = true
  L6_2 = L4_2
  L5_2 = L4_2.createWidget
  L7_2 = "MultistateWidget"
  L8_2 = "eq_arena_step"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = 0
  L12_2 = L7_1
  L13_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2.inheritsPick = true
  L6_2 = A2_2.type
  L5_2.multistate = L6_2
  L7_2 = A3_2
  L6_2 = A3_2.is_available
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L5_2.colour = "#ffffff"
  else
    L5_2.colour = "#969696"
  end
  return L4_2
end

L5_1.create_steps_widget = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.steps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.cont
    L7_2.visible = false
  end
  L2_2 = A0_2.next_panel
  L2_2.visible = false
  L2_2 = A0_2.next_league
  L2_2.visible = false
  L2_2 = A0_2.scene
  L2_2 = L2_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = A1_2
    if L0_3 then
      L0_3 = L0_1.pause
      L1_3 = A1_2
      L0_3(L1_3)
    end
    L0_3 = ipairs
    L1_3 = A0_2.steps
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L4_3.cont
      L6_3 = L3_1.build_sequency
      L7_3 = {}
      L7_3.processor = nil
      L8_3 = {}
      L9_3 = {}
      L10_3 = {}
      L11_3 = Sandbox
      L11_3 = L11_3.ControllerAlpha
      L12_3 = L5_3.Color
      L11_3 = L11_3(L12_3)
      L10_3.Begin = 0.05
      L10_3.End = 1
      L10_3[1] = L11_3
      L9_3[1] = L10_3
      L8_3.time = 0.6
      L8_3[1] = L9_3
      L7_3[1] = L8_3
      L6_3 = L6_3(L7_3)
      L7_3 = L5_3.Thread
      L8_3 = L7_3
      L7_3 = L7_3.AddThread
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
      L8_3 = L6_3
      L7_3 = L6_3.Start
      L7_3(L8_3)
      L5_3.visible = true
      L7_3 = L0_1.pause
      L8_3 = 0.1
      L7_3(L8_3)
    end
    L0_3 = A0_2.next_step
    if L0_3 then
      L0_3 = A0_2.next_panel
      L1_3 = L0_3.Transform
      L1_3 = L1_3.Translate
      L2_3 = L3_1.build_sequency
      L3_3 = {}
      L3_3.processor = nil
      L4_3 = {}
      L5_3 = {}
      L6_3 = {}
      L7_3 = Sandbox
      L7_3 = L7_3.ControllerAlpha
      L8_3 = L0_3.Color
      L7_3 = L7_3(L8_3)
      L6_3.Begin = 0.05
      L6_3.End = 1
      L6_3[1] = L7_3
      L5_3[1] = L6_3
      L4_3.time = 0.4
      L4_3[1] = L5_3
      L3_3[1] = L4_3
      L2_3 = L2_3(L3_3)
      L3_3 = L0_3.Thread
      L4_3 = L3_3
      L3_3 = L3_3.AddThread
      L5_3 = L2_3
      L3_3(L4_3, L5_3)
      L4_3 = L2_3
      L3_3 = L2_3.Start
      L3_3(L4_3)
      L3_3 = L3_1.build_sequency
      L4_3 = {}
      L4_3.processor = nil
      L5_3 = {}
      L6_3 = {}
      L7_3 = {}
      L8_3 = Sandbox
      L8_3 = L8_3.ControllerTranslate
      L9_3 = L0_3.Transform
      L8_3 = L8_3(L9_3)
      L9_3 = {}
      L10_3 = L1_3.x
      L11_3 = L1_3.y
      L11_3 = L11_3 - 6
      L9_3[1] = L10_3
      L9_3[2] = L11_3
      L7_3.Begin = L9_3
      L9_3 = {}
      L10_3 = L1_3.x
      L11_3 = L1_3.y
      L9_3[1] = L10_3
      L9_3[2] = L11_3
      L7_3.End = L9_3
      L7_3[1] = L8_3
      L6_3[1] = L7_3
      L5_3.time = 0.3
      L5_3[1] = L6_3
      L4_3[1] = L5_3
      L3_3 = L3_3(L4_3)
      L4_3 = L0_3.Thread
      L5_3 = L4_3
      L4_3 = L4_3.AddThread
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
      L5_3 = L3_3
      L4_3 = L3_3.Start
      L4_3(L5_3)
      L0_3.visible = true
      L4_3 = A0_2.anim_league_icon
      L4_3 = L4_3.image
      if L4_3 then
        L4_3 = L0_1.pause
        L5_3 = 0.3
        L4_3(L5_3)
        L4_3 = A0_2.next_league
        L5_3 = L3_1.build_sequency
        L6_3 = {}
        L6_3.processor = nil
        L7_3 = {}
        L8_3 = {}
        L9_3 = {}
        L10_3 = Sandbox
        L10_3 = L10_3.ControllerAlpha
        L11_3 = L4_3.Color
        L10_3 = L10_3(L11_3)
        L9_3.Begin = 0.05
        L9_3.End = 1
        L9_3[1] = L10_3
        L8_3[1] = L9_3
        L7_3.time = 0.3
        L7_3[1] = L8_3
        L6_3[1] = L7_3
        L5_3 = L5_3(L6_3)
        L6_3 = L4_3.Thread
        L7_3 = L6_3
        L6_3 = L6_3.AddThread
        L8_3 = L5_3
        L6_3(L7_3, L8_3)
        L7_3 = L5_3
        L6_3 = L5_3.Start
        L6_3(L7_3)
        L4_3.visible = true
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L5_1.appear_anim = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.new_step
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.steps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.new_step
    L8_2 = L6_2.id
    if L7_2 == L8_2 then
      L7_2 = A0_2.scene
      L7_2 = L7_2.root_thread
      L8_2 = L7_2
      L7_2 = L7_2.AddThread
      
      function L9_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = L0_1.pause
        L1_3 = A1_2
        L0_3(L1_3)
        L0_3 = L4_1.animate_widget
        L1_3 = L6_2.cont
        L2_3 = nil
        L3_3 = 1.3
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L7_2(L8_2, L9_2)
      break
    end
  end
  A0_2.new_step = nil
end

L5_1.show_new_step = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene
  L1_2 = L1_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = nil
    while true do
      L1_3 = MyGUI
      L1_3 = L1_3.InputManager
      L1_3 = L1_3.getInstancePtr
      L1_3 = L1_3()
      L2_3 = L1_3
      L1_3 = L1_3.getTopModalWidget
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        break
      end
      L0_3 = true
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3()
    end
    if L0_3 then
      L1_3 = L0_1.pause
      L2_3 = 0.3
      L1_3(L2_3)
    end
    L1_3 = A0_2.root
    L2_3 = L3_1.build_sequency
    L3_3 = {}
    L4_3 = {}
    L5_3 = {}
    L6_3 = Sandbox
    L6_3 = L6_3.ControllerScaleX
    L7_3 = L1_3.Transform
    L6_3 = L6_3(L7_3)
    L5_3.Begin = 1
    L5_3.End = 0.05
    L5_3[1] = L6_3
    L6_3 = L8_1
    L4_3.time = L6_3
    
    function L6_3()
      local L0_4, L1_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.fill
      L0_4(L1_4)
      L0_4 = A0_2.scene
      L1_4 = L0_4
      L0_4 = L0_4.resize_steps_panel
      L0_4(L1_4)
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.appear_anim
      L0_4(L1_4)
    end
    
    L4_3.on_end = L6_3
    L4_3[1] = L5_3
    L5_3 = {}
    L6_3 = {}
    L7_3 = Sandbox
    L7_3 = L7_3.ControllerScaleX
    L8_3 = L1_3.Transform
    L7_3 = L7_3(L8_3)
    L6_3.Begin = 0.05
    L6_3.End = 1
    L6_3[1] = L7_3
    L7_3 = L8_1
    L5_3.time = L7_3
    L5_3[1] = L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L2_3 = L2_3(L3_3)
    L4_3 = L2_3
    L3_3 = L2_3.Start
    L3_3(L4_3)
    L3_3 = L1_3.Thread
    L4_3 = L3_3
    L3_3 = L3_3.AddThread
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
  end
  
  L1_2(L2_2, L3_2)
end

L5_1.show_change_anim = L9_1
return L5_1
