local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L5_1.widgetType = 1
L5_1.size = 58

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle_safe
  A0_2._tab = A1_2
  L4_2 = L2_2
  L3_2 = L2_2.get_progress_target
  L3_2 = L3_2(L4_2)
  A0_2.progress_target = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_pass_def
  L3_2 = L3_2(L4_2)
  A0_2.pass_def = L3_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L5_1.get_common = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L5_1.get_pass = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/season_battle/safe_item.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.widget = L3_2
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.animated = A2_2
  L4_2 = L4_1.setup_button_click
  L5_2 = L3_2
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.show_safe_popup
    L2_3 = L3_2
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "reward_container"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_2.pass_def
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.setup_button_click
  L5_2 = A0_2.widget
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "buy_progress_button"
  L5_2 = L5_2(L6_2, L7_2)
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_progress_purchase_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.setup_button_click
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._tab
    L1_3 = L0_3
    L0_3 = L0_3.on_pass_reward_clicked
    L2_3 = A0_2.widget
    L3_3 = A0_2.pass_def
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.widget
  return L4_2
end

L5_1.create_widget = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2
  if A1_2 then
    L3_2 = A1_2.progress_target
  end
  L3_2 = A2_2 >= L3_2 or not A1_2 and L3_2
  return L3_2
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L1_2.width
  L5_2 = L2_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.season_battle_safe
  L5_2 = L3_2.model
  L5_2 = L5_2.season_battle
  L5_2 = L5_2.state
  L5_2 = L5_2.progress
  L6_2 = A0_2.progress_target
  L5_2 = L5_2 >= L6_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "reward"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "target"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "buy_progress_button"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "buy_progress_arrow"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "pedestal"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "button"
  L11_2 = L11_2(L12_2, L13_2)
  if L4_2 then
    L12_2 = L3_2.model
    L12_2 = L12_2.season_battle
    L13_2 = L12_2
    L12_2 = L12_2.has_battle_pass
    L14_2 = A0_2.pass_def
    L14_2 = L14_2.level_name
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L4_2
    L13_2 = L4_2.is_visible
    L13_2 = L13_2(L14_2)
    L6_2.visible = L13_2
    L14_2 = images
    L14_2 = L14_2.season_battle
    L15_2 = A0_2.pass_def
    L15_2 = L15_2.level_name
    L16_2 = "_pedestal"
    L15_2 = L15_2 .. L16_2
    L14_2 = L14_2[L15_2]
    L10_2.image = L14_2
    L14_2 = A0_2.animated
    if L14_2 then
      L15_2 = A0_2
      L14_2 = A0_2.set_appear_anim
      L16_2 = L6_2
      L14_2(L15_2, L16_2)
      A0_2.animated = false
    end
    L15_2 = L6_2
    L14_2 = L6_2.findWidget
    L16_2 = "lock"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = images
    L15_2 = L15_2.icons
    L15_2 = L15_2.season_battle
    L16_2 = A0_2.pass_def
    L16_2 = L16_2.level_name
    L17_2 = "_pass"
    L16_2 = L16_2 .. L17_2
    L15_2 = L15_2[L16_2]
    L14_2.image = L15_2
    L15_2 = L6_2
    L14_2 = L6_2.findWidget
    L16_2 = "lock"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = not L12_2
    L14_2.visible = L15_2
    L14_2 = not L12_2
    L11_2.visible = L14_2
    L15_2 = A0_2
    L14_2 = A0_2.redraw_complete
    L16_2 = L5_2
    L14_2(L15_2, L16_2)
  else
    L6_2.visible = false
  end
  L12_2 = L3_2.model
  L12_2 = L12_2.season_rewards
  L13_2 = L12_2
  L12_2 = L12_2.get_previous_def
  L14_2 = A0_2.pass_def
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L3_2.model
  L13_2 = L13_2.season_battle
  L13_2 = L13_2.state
  L13_2 = L13_2.progress
  if not L5_2 then
    L14_2 = L7_2.visible
    if L14_2 then
      L14_2 = L3_2.model
      L14_2 = L14_2.season_battle
      L15_2 = L14_2
      L14_2 = L14_2.has_battle_pass
      L16_2 = "golden"
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L14_2 = L6_1
        L15_2 = A0_2.pass_def
        if not L15_2 then
          L15_2 = A0_2.common_def
        end
        L16_2 = L12_2
        L17_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        if L14_2 then
          L8_2.visible = true
          L8_2.enabled = true
          L14_2 = L3_2.model
          L14_2 = L14_2.season_battle
          L15_2 = L14_2
          L14_2 = L14_2.get_progress_price
          L14_2 = L14_2(L15_2)
          L15_2 = L3_1.int_to_string
          L16_2 = L14_2
          L15_2 = L15_2(L16_2)
          L16_2 = " #ffffff"
          L17_2 = TRSTR
          L17_2 = L17_2.icon_gems
          L15_2 = L15_2 .. L16_2 .. L17_2
          L8_2.caption = L15_2
          L15_2 = L3_2.model
          L15_2 = L15_2.user
          L15_2 = L15_2.resources
          L15_2 = L15_2.gems
          if L14_2 > L15_2 then
            L8_2.textColour = "#ff2400"
          else
            L8_2.textColour = "#ffffff"
          end
          L9_2.visible = true
          L15_2 = A0_2.arrow_animator
          if not L15_2 then
            L15_2 = L0_1.new
            L16_2 = {}
            L17_2 = Sandbox
            L17_2 = L17_2.ControllerTranslate
            L18_2 = L9_2.Transform
            L17_2 = L17_2(L18_2)
            L18_2 = {}
            L19_2 = 0
            L20_2 = 0
            L18_2[1] = L19_2
            L18_2[2] = L20_2
            L16_2.Begin = L18_2
            L18_2 = {}
            L19_2 = 3
            L20_2 = 0
            L18_2[1] = L19_2
            L18_2[2] = L20_2
            L16_2.End = L18_2
            L16_2[1] = L17_2
            L15_2 = L15_2(L16_2)
            L16_2 = L0_1.new
            L17_2 = {}
            L18_2 = Sandbox
            L18_2 = L18_2.Processor
            L18_2 = L18_2()
            L17_2.Loop = true
            L17_2.Time = 0.8
            L19_2 = L0_1.new
            L20_2 = {}
            L21_2 = Sandbox
            L21_2 = L21_2.ControllerBidirect
            L22_2 = L15_2
            L21_2, L22_2 = L21_2(L22_2)
            L20_2[1] = L21_2
            L20_2[2] = L22_2
            L19_2 = L19_2(L20_2)
            L17_2.Controller = L19_2
            L17_2[1] = L18_2
            L16_2 = L16_2(L17_2)
            A0_2.arrow_animator = L16_2
            L16_2 = L9_2.Thread
            L17_2 = L16_2
            L16_2 = L16_2.AddThread
            L18_2 = A0_2.arrow_animator
            L16_2(L17_2, L18_2)
            L16_2 = A0_2.arrow_animator
            L17_2 = L16_2
            L16_2 = L16_2.Start
            L16_2(L17_2)
          end
      end
    end
  end
  else
    L8_2.visible = false
    L9_2.visible = false
    L14_2 = A0_2.arrow_animator
    if L14_2 then
      L14_2 = A0_2.arrow_animator
      L15_2 = L14_2
      L14_2 = L14_2.Stop
      L14_2(L15_2)
      A0_2.arrow_animator = nil
    end
  end
end

L5_1.update_widget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.widget
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "target"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = L3_1.int_to_string
  L5_2 = A0_2.progress_target
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L5_1.redraw_complete = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.build_sequency
  L3_2 = {}
  L3_2.processor = nil
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.ControllerAlpha
  L8_2 = A1_2.Color
  L7_2 = L7_2(L8_2)
  L6_2.Begin = 0.05
  L6_2.End = 1
  L6_2[1] = L7_2
  L5_2[1] = L6_2
  L4_2.time = 1.5
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  return L2_2
end

L5_1.set_appear_anim = L7_1
return L5_1
