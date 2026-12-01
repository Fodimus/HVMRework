local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "he_tutorial_modal"

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/tutorial_window.layout"
  A0_2.time = 1
end

L4_1._init = L5_1
L5_1 = {}
L5_1.common = true

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
  L1_2 = A0_2._reskin
  if not L1_2 then
    L1_2 = "common"
  end
  A0_2._reskin = L1_2
  L1_2 = A0_2._reskin
  L1_2 = L5_1[L1_2]
  if L1_2 then
    L1_2 = A0_2._reskin
    if L1_2 then
      goto lbl_20
    end
  end
  L1_2 = "common"
  ::lbl_20::
  A0_2._art_reskin = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_animate
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.hero_event
  L2_2 = L1_2
  L1_2 = L1_2.save_tutorial_season
  L1_2(L2_2)
end

L4_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
  L1_2 = A0_2._reskin
  if not L1_2 then
    L1_2 = "common"
  end
  A0_2._reskin = L1_2
  L1_2 = A0_2._reskin
  L1_2 = L5_1[L1_2]
  if L1_2 then
    L1_2 = A0_2._reskin
    if L1_2 then
      goto lbl_20
    end
  end
  L1_2 = "common"
  ::lbl_20::
  A0_2._art_reskin = L1_2
end

L4_1.on_show_modal = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = L2_2.active
    if L3_2 then
      L3_2 = L2_2.current_season
      L3_2 = L3_2.reskin
      A0_2._reskin = L3_2
      L3_2 = L2_2.end_at
      A0_2._end_action_time = L3_2
  end
  else
    A0_2._end_action_time = 0
  end
end

L4_1.set_end_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 <= L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = L2_1.instance
    L3_2 = A0_2._end_action_time
    if L3_2 then
      L3_2 = A0_2._end_action_time
      L5_2 = L2_2
      L4_2 = L2_2.server_time
      L4_2 = L4_2(L5_2)
      if L3_2 <= L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L4_1.update = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_continue_btn_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "action.hero_event_"
  L4_2 = A0_2._reskin
  L5_2 = ".title"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = 1
  L3_2 = 4
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "step_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "image"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.GetDelayedImage
      L10_2 = "gamedata/art/hero_event/"
      L11_2 = A0_2._art_reskin
      L12_2 = "/tutorial/step_"
      L13_2 = L5_2
      L14_2 = ".nxi"
      L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.image = L8_2
    end
  end
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "arrow_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "image"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.GetDelayedImage
      L10_2 = "gamedata/art/hero_event/"
      L11_2 = A0_2._art_reskin
      L12_2 = "/tutorial/arrow.nxi"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.image = L8_2
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "continue_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_user_squad
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[1]
  if L5_2 then
    L5_2 = TRSTR
    L5_2 = L5_2.CONTINUE_BUTTON
    L2_2.caption = L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2["hero_event.set_team"]
    L2_2.caption = L5_2
  end
end

L4_1.setup_ui = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.build_sequency
  L3_2 = {}
  L3_2.processor = nil
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A0_2.Color
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.Color
  L8_2 = L8_2.Alpha
  L6_2.Begin = L8_2
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2.time = A1_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = 0.5
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = 1
    L1_3 = 4
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = A0_2.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "step_"
      L7_3 = L3_3
      L6_3 = L6_3 .. L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = L4_3.Color
      L5_3.Alpha = 0
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "arrow_"
      L8_3 = L3_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      if L5_3 then
        L6_3 = L5_3.Color
        L6_3.Alpha = 0
      end
    end
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "continue"
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L0_3.Color
    L1_3.Alpha = 0
    L2_3 = L0_3
    L1_3 = L0_3.findWidget
    L3_3 = "continue_btn"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.visible = false
    L1_3 = L0_1.pause
    L2_3 = L1_2
    L1_3(L2_3)
    L1_3 = 1
    L2_3 = 4
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "step_"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = L6_1
      L7_3 = L5_3
      L8_3 = L1_2
      L6_3(L7_3, L8_3)
      L6_3 = L4_3 - 1
      L7_3 = A0_2.root
      L8_3 = L7_3
      L7_3 = L7_3.findWidget
      L9_3 = "arrow_"
      L10_3 = L6_3
      L9_3 = L9_3 .. L10_3
      L7_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L8_3 = L6_1
        L9_3 = L7_3
        L10_3 = L1_2
        L8_3(L9_3, L10_3)
      end
      if L4_3 == 4 then
        L9_3 = L0_3
        L8_3 = L0_3.findWidget
        L10_3 = "continue_btn"
        L8_3 = L8_3(L9_3, L10_3)
        L8_3.visible = true
        L8_3 = L6_1
        L9_3 = L0_3
        L10_3 = L1_2
        L8_3(L9_3, L10_3)
      end
      L8_3 = L0_1.pause
      L9_3 = L1_2
      L8_3(L9_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L4_1.start_animate = L7_1
return L4_1
