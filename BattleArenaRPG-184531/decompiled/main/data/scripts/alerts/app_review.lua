local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.bubble"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)
L7_1.name = "app_review"
L8_1 = 0.9
L9_1 = 0.2
L10_1 = 0.07
L11_1 = 1.5
L12_1 = 0.05
L13_1 = 0.3
L14_1 = 0.5

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/app_review_alert.layout"
  L2_2 = {}
  A0_2.anim = L2_2
end

L7_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = 1
  L2_2 = 5
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "star_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonPressed
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_star_click
      L3_3 = L4_2
      L1_3(L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L1_2 = L3_1.format_underline_text_button
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "later"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["app_review.notnow"]
  L3_2.text = L4_2
  L3_2.align = "Center"
  L3_2.colour = "#0fe7ff"
  L3_2.shadow = "#0d3042"
  L3_2.outline = "#000000"
  L3_2.font = "ng_main_10_ol"
  L1_2(L2_2, L3_2)
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = coroutine
    L0_3 = L0_3.yield
    L1_3 = 0.1
    L0_3(L1_3)
    L0_3 = 1
    L1_3 = 5
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = "star_panel_"
      L5_3 = L3_3
      L4_3 = L4_3 .. L5_3
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = {}
      L7_3 = 20
      L8_3 = 20
      L6_3[1] = L7_3
      L6_3[2] = L8_3
      L5_3.Origin = L6_3
      L5_3.visible = true
      L6_3 = Sandbox
      L6_3 = L6_3.Processor
      L6_3 = L6_3()
      L7_3 = A0_2.anim
      L7_3[L4_3] = L6_3
      L7_3 = L6_1.build_sequency
      L8_3 = {}
      L8_3.processor = L6_3
      L9_3 = {}
      L10_3 = {}
      L11_3 = Sandbox
      L11_3 = L11_3.ControllerScale
      L12_3 = L5_3.Transform
      L11_3 = L11_3(L12_3)
      L12_3 = L14_1
      L10_3.Begin = L12_3
      L10_3.End = 1
      L10_3[1] = L11_3
      L11_3 = L13_1
      L9_3.time = L11_3
      L9_3[1] = L10_3
      L8_3[1] = L9_3
      L7_3 = L7_3(L8_3)
      L9_3 = L6_3
      L8_3 = L6_3.Start
      L8_3(L9_3)
      L8_3 = L5_3.Thread
      L9_3 = L8_3
      L8_3 = L8_3.AddThread
      L10_3 = L6_3
      L8_3(L9_3, L10_3)
      L8_3 = coroutine
      L8_3 = L8_3.yield
      L9_3 = L12_1
      L8_3(L9_3)
    end
    L0_3 = L13_1
    L0_3 = -L0_3
    L1_3 = L12_1
    L0_3 = L0_3 + L1_3
    A0_2.refresh_cooldown = L0_3
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._anim_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._anim_thread
  L1_2(L2_2, L3_2)
end

L7_1.on_show = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = 1
  L2_2 = 5
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "star_panel_"
    L6_2 = L4_2
    L5_2 = L5_2 .. L6_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L7_2 = L6_2.Transform
    L7_2.Scale = 1
  end
end

L7_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._anim_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._anim_thread
    L1_2(L2_2, L3_2)
  end
  L1_2 = ipairs
  L2_2 = A0_2.anim
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.Stop
    L6_2(L7_2)
  end
  A0_2.refresh_cooldown = nil
end

L7_1.stop_animation = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_animation
  L1_2(L2_2)
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = 1
    L1_3 = 5
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = "star_panel_"
      L5_3 = L3_3
      L4_3 = L4_3 .. L5_3
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = L4_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_2.anim
      L6_3 = L6_3[L4_3]
      L7_3 = L6_1.build_sequency
      L8_3 = {}
      L8_3.processor = L6_3
      L9_3 = {}
      L10_3 = {}
      L11_3 = Sandbox
      L11_3 = L11_3.ControllerScale
      L12_3 = L5_3.Transform
      L11_3 = L11_3(L12_3)
      L10_3.Begin = 1
      L12_3 = L8_1
      L10_3.End = L12_3
      L10_3[1] = L11_3
      L11_3 = L9_1
      L9_3.time = L11_3
      L9_3[1] = L10_3
      L10_3 = {}
      L11_3 = {}
      L12_3 = Sandbox
      L12_3 = L12_3.ControllerScale
      L13_3 = L5_3.Transform
      L12_3 = L12_3(L13_3)
      L13_3 = L8_1
      L11_3.Begin = L13_3
      L11_3.End = 1
      L11_3[1] = L12_3
      L12_3 = L9_1
      L10_3.time = L12_3
      L10_3[1] = L11_3
      L8_3[1] = L9_3
      L8_3[2] = L10_3
      L7_3(L8_3)
      L8_3 = L6_3
      L7_3 = L6_3.Start
      L7_3(L8_3)
      L7_3 = L5_3.Thread
      L8_3 = L7_3
      L7_3 = L7_3.AddThread
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L8_3 = L10_1
      L7_3(L8_3)
    end
    L0_3 = L13_1
    L0_3 = -L0_3
    L0_3 = L0_3 * 2
    L1_3 = L10_1
    L0_3 = L0_3 + L1_3
    A0_2.refresh_cooldown = L0_3
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._anim_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._anim_thread
  L1_2(L2_2, L3_2)
end

L7_1.animate_stars = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.refresh_cooldown
  if L2_2 then
    L2_2 = A0_2.refresh_cooldown
    L2_2 = L2_2 + A1_2
    A0_2.refresh_cooldown = L2_2
    L2_2 = A0_2.refresh_cooldown
    L3_2 = L11_1
    if L2_2 > L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.animate_stars
      L2_2(L3_2)
      A0_2.refresh_cooldown = 0
    end
  end
end

L7_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_animation
  L1_2(L2_2)
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L7_1.on_later_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  A0_2.result = "review"
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L7_1.on_review_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.stars = A1_2
  L2_2 = 1
  L3_2 = 5
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "star_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2 <= A1_2
    L6_2.stateSelected = L7_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "review"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L3_2 = A0_2
  L2_2 = A0_2.stop_animation
  L2_2(L3_2)
end

L7_1.on_star_click = L15_1
return L7_1
