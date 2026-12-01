local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.mehanics_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tutorial_fader"
L6_1 = L6_1(L7_1)
L7_1 = 40001
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.quests_lines
  L3_2 = L7_1
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.state
    L4_2 = L3_1.quest_state
    L4_2 = L4_2.complete
    L3_2 = L3_2 == L4_2
  end
  return L3_2
end

L8_1.check_mehanics_ready = L9_1

function L9_1(A0_2)
  local L1_2
  while true do
    L1_2 = L2_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L1_2 = L2_1.current_scene
      L1_2 = L1_2.top_modal
      L1_2 = L1_2.is_a
      L1_2 = L1_2[A0_2]
      if L1_2 then
        L1_2 = L2_1.current_scene
        L1_2 = L1_2.top_modal
        return L1_2
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.quests.quests_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "window.quests.quests_daily_events_rewards_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.current_scene
  L5_2 = L3_2
  L4_2 = L3_2.lock_buttons
  L6_2 = "quests"
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.current_scene
  L4_2 = L4_2.map
  L4_2 = L4_2.on_mouse_down
  L5_2 = L3_2.map
  
  function L6_2()
    local L0_3, L1_3
  end
  
  L5_2.on_mouse_down = L6_2
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L3_2.map
    L1_3 = L4_2
    L0_3.on_mouse_down = L1_3
  end
  
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L6_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show_message
    L3_3 = TRSTR
    L3_3 = L3_3["tutorial.you_passed_first_quest"]
    L1_3(L2_3, L3_3)
    L1_3 = L5_1.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = L2_1.current_scene
    L3_3 = L3_3.gui
    L4_3 = "quests"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = "quest"
    L4_3.k1 = "start"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L9_1
    L2_3 = L1_2
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3.tab_bar
    L3_3 = L2_3
    L2_3 = L2_3.get_current_tab
    L2_3 = L2_3(L3_3)
    L3_3 = L1_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWindowButtonWidget
    L5_3 = "close"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.enabled = false
    L4_3 = L1_3
    L3_3 = L1_3.set_manual_scroll
    L5_3 = false
    L3_3(L4_3, L5_3)
    L3_3 = L1_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "tabs_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.needMouse = false
    L3_3 = L2_3.on_button_click
    
    function L4_3()
      local L0_4, L1_4
    end
    
    L2_3.on_button_click = L4_3
    L4_3 = L5_2
    L4_3()
    L4_3 = L5_1.instance
    L4_3 = L4_3.advisor
    L5_3 = L4_3
    L4_3 = L4_3.hide
    L4_3(L5_3)
    L5_3 = L1_3
    L4_3 = L1_3.get_ready_quest_layout
    L6_3 = L7_1
    L4_3, L5_3 = L4_3(L5_3, L6_3)
    while not L4_3 do
      L6_3 = coroutine
      L6_3 = L6_3.yield
      L6_3()
      L7_3 = L1_3
      L6_3 = L1_3.get_ready_quest_layout
      L8_3 = L7_1
      L6_3, L7_3 = L6_3(L7_3, L8_3)
      L5_3 = L7_3
      L4_3 = L6_3
    end
    L6_3 = false
    L8_3 = L4_3
    L7_3 = L4_3.findWidget
    L9_3 = "button"
    L7_3 = L7_3(L8_3, L9_3)
    L8_3 = L7_3
    L7_3 = L7_3.eventMouseButtonClick
    
    function L9_3(...)
      local L0_4, L1_4
      L0_4 = true
      L6_3 = L0_4
    end
    
    L7_3(L8_3, L9_3)
    L7_3 = L5_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.show
    L9_3 = L4_3
    L10_3 = "button"
    L7_3(L8_3, L9_3, L10_3)
    while not L6_3 do
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L7_3()
    end
    L7_3 = L5_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.hide
    L7_3(L8_3)
    L7_3 = L5_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.close
    L7_3(L8_3)
    L8_3 = L1_3
    L7_3 = L1_3.process_get_award
    L9_3 = L5_3
    L10_3 = L4_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "quest"
    L10_3.k1 = "1"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = L1_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWindowButtonWidget
    L9_3 = "close"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = true
    L8_3 = L1_3
    L7_3 = L1_3.set_manual_scroll
    L9_3 = true
    L7_3(L8_3, L9_3)
    L7_3 = L1_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "tabs_panel"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = true
    L8_3 = L4_3
    L7_3 = L4_3.findWidget
    L9_3 = "button"
    L7_3 = L7_3(L8_3, L9_3)
    L8_3 = L7_3
    L7_3 = L7_3.eventMouseButtonClick
    
    function L9_3()
      local L0_4, L1_4, L2_4
      L0_4 = L1_3.tab_bar
      L1_4 = L0_4
      L0_4 = L0_4.get_current_tab
      L0_4 = L0_4(L1_4)
      L1_4 = L0_4
      L0_4 = L0_4._on_button_click
      L2_4 = L4_3
      L0_4(L1_4, L2_4)
    end
    
    L7_3(L8_3, L9_3)
    L2_3.on_button_click = L3_3
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.complete
    L7_3(L8_3)
  end
  
  L6_2(L7_2, L8_2)
end

L8_1.start = L10_1
return L8_1
