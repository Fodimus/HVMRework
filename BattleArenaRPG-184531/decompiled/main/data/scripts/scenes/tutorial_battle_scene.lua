local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.base_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "scenes.stage_battle_scene"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.resource_label"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "tutorial.tutorial_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.edge_show"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "TutorialBattleScene"
L10_1 = 1
L11_1 = 4
L12_1 = {}

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.create_battle
  L1_2 = L1_2(L2_2)
  A0_2.battle = L1_2
end

L9_1.create_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.delegate = A1_2
  L2_2 = A0_2.delegate
  L2_2.scene = A0_2
  A0_2.loot_collected = 0
  L2_2 = L2_1.add_chest
  A0_2.add_chest = L2_2
  L2_2 = L2_1.set_gold
  A0_2.set_gold = L2_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.delegate
  L3_2 = L3_2.battle_layout
  if L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/battle/tutorial_gui.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    A0_2.stage_gui = L3_2
    L3_2 = A0_2.stage_gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "battle_container"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = A0_2.delegate
    L6_2 = L6_2.battle_layout
    L7_2 = ""
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L2_1.object_to_ui
    A0_2.object_to_ui = L4_2
    L4_2 = A0_2.stage_gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "gold_label"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L5_1
      L6_2 = L4_2
      L7_2 = A0_2
      L5_2 = L5_2(L6_2, L7_2)
      A0_2.gold_label = L5_2
      L5_2 = L2_1.show_gold_drop
      A0_2.show_gold_drop = L5_2
    end
    L5_2 = A0_2.stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "loot_label"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L5_1
      L7_2 = L5_2
      L8_2 = A0_2
      L6_2 = L6_2(L7_2, L8_2)
      A0_2.loot_label = L6_2
      L6_2 = L2_1.show_drop
      A0_2.show_drop = L6_2
    end
  else
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/battle/tutorial_gui.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    A0_2.stage_gui = L3_2
  end
  L3_2 = A0_2.stage_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "speedup"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = L6_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tutorial/npc_popup.layout"
  L7_2 = ""
  L8_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.skin_prefix = "ng_speech_popup"
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.npc_popup = L3_2
  L3_2 = A0_2.npc_popup
  L3_2 = L3_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "fight"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2.npc_popup
    L0_3.clicked = true
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L6_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tutorial/use_skill_popup.layout"
  L7_2 = ""
  L8_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.popup_bottom = L3_2
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pause"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2.allow_pause_battle = true
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_pause
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.drop_up_heroes
  L4_2(L5_2)
  L4_2 = A0_2.delegate
  L4_2 = L4_2.battle_layout
  if L4_2 then
    L4_2 = A1_2.sound_button
    if L4_2 then
      L4_2 = A1_2.sound_button
      L4_2.visible = true
      L4_2 = A0_2.stage_gui
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "timer"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = MyGUI
      L5_2 = L5_2.IntPoint
      L6_2 = L4_2.left
      L6_2 = L6_2 - 30
      L7_2 = L4_2.top
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.position = L5_2
      L5_2 = L7_1.show_drop_down
      L6_2 = A1_2.sound_button
      L7_2 = L10_1
      L5_2(L6_2, L7_2)
    end
    L4_2 = L7_1.show_drop_down
    L5_2 = A0_2.stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer_container"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L10_1
    L4_2(L5_2, L6_2)
    L4_2 = L7_1.show_drop_down
    L5_2 = A0_2.stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "gold_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L10_1
    L4_2(L5_2, L6_2)
    L4_2 = L7_1.show_drop_down
    L5_2 = A0_2.stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "loot_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L10_1
    L4_2(L5_2, L6_2)
    L4_2 = L7_1.show_drop_down
    L5_2 = A0_2.stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "wave_dropdown"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L10_1
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_stage_progress
  L4_2(L5_2)
end

L9_1.present = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.show_drop_up
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L10_1
  L1_2(L2_2, L3_2)
  L1_2 = L7_1.show_drop_up
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L10_1
  L1_2(L2_2, L3_2)
end

L9_1.drop_up_heroes = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = "heroes"
  L4_2 = "heroes_bg"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.ControllerManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.createItem
    L9_2 = "ControllerPosition"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L6_2.left
    L10_2 = application
    L10_2 = L10_2.size
    L10_2 = L10_2.height
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L8_2 = L10_1
    L7_2.time = L8_2
    L7_2["function"] = "Inertional"
    L8_2 = MyGUI
    L8_2 = L8_2.ControllerManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.addItem
    L10_2 = L6_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L9_1.drop_down_heroes = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "mp_progress"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = A1_2
  end
end

L9_1.heroes_visible = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L1_2 = L1_2.hide_params_on_btns
  A0_2.hide_parameters = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.setup_heroes_buttons
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.setup_heroes_buttons = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L9_1.allow_cancel_battle = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L1_1.is_autoplay_visible = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L1_1.is_speedup_visible = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L8_2 = A0_2
  L7_2 = A0_2.pause_battle
  L7_2(L8_2)
  A1_2.forwarded = true
  L7_2 = A1_2.delegate
  L8_2 = L7_2
  L7_2 = L7_2.unfreeze
  L7_2(L8_2)
  L7_2 = A2_2
  L8_2 = A1_2.delegate
  L8_2 = L8_2.root
  L9_2 = L8_2
  L8_2 = L8_2.LocalToGlobal
  L10_2 = A1_2.delegate
  L11_2 = L10_2
  L10_2 = L10_2.get_speech_pos
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = A0_2.npc_popup
  L9_2.clicked = false
  A0_2.clicked = false
  A0_2.npc_message = true
  if A6_2 then
    L9_2 = A0_2.npc_popup
    L9_2 = L9_2.widget
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "fight"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
    L9_2 = A0_2.npc_popup
    L9_2 = L9_2.widget
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "next"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  else
    L9_2 = A0_2.npc_popup
    L9_2 = L9_2.widget
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "fight"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L9_2 = A0_2.npc_popup
    L9_2 = L9_2.widget
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "next"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntRect
  L10_2 = L8_2.x
  L11_2 = L8_2.y
  L12_2 = L8_2.x
  L13_2 = L8_2.y
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2.npc_popup
  L11_2 = L10_2
  L10_2 = L10_2.show
  L12_2 = A0_2.npc_popup
  L13_2 = L12_2
  L12_2 = L12_2.align
  L14_2 = "top"
  L15_2 = L9_2
  L16_2 = nil
  L17_2 = A3_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L7_2
  L10_2(L11_2, L12_2, L13_2)
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A1_2.delegate
    L0_3 = L0_3.root
    L1_3 = L0_3
    L0_3 = L0_3.LocalToGlobal
    L2_3 = A1_2.delegate
    L3_3 = L2_3
    L2_3 = L2_3.get_speech_pos
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    L8_2 = L0_3
    L0_3 = MyGUI
    L0_3 = L0_3.IntRect
    L1_3 = L8_2.x
    L2_3 = L8_2.y
    L3_3 = L8_2.x
    L4_3 = L8_2.y
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    L9_2 = L0_3
    L0_3 = L9_2
    return L0_3
  end
  
  A0_2.active_popup_align = L10_2
  L10_2 = A0_2.npc_popup
  A0_2.active_popup = L10_2
  L10_2 = A0_2.npc_popup
  L11_2 = L10_2
  L10_2 = L10_2.wait_animation
  L10_2(L11_2)
  L10_2 = L11_1
  while true do
    L11_2 = A0_2.clicked
    if L11_2 then
      break
    end
    L11_2 = A0_2.npc_popup
    L11_2 = L11_2.clicked
    if not (not L11_2 and 0 < L10_2) then
      break
    end
    L11_2 = coroutine
    L11_2 = L11_2.yield
    L11_2 = L11_2()
    L10_2 = L10_2 - L11_2
  end
  L11_2 = A0_2.clicked
  if not L11_2 then
    L11_2 = A0_2.npc_popup
    L11_2 = L11_2.clicked
    if not L11_2 then
      if A5_2 then
        if A6_2 then
          L11_2 = "fight"
          if L11_2 then
            goto lbl_101
          end
        end
        L11_2 = "next_tap"
        ::lbl_101::
        L13_2 = A5_2
        L12_2 = A5_2.show_pointer_on_widget
        L14_2 = A0_2.npc_popup
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = L11_2
        L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
      end
      while true do
        L11_2 = A0_2.clicked
        if L11_2 then
          break
        end
        L11_2 = A0_2.npc_popup
        L11_2 = L11_2.clicked
        if L11_2 then
          break
        end
        L11_2 = coroutine
        L11_2 = L11_2.yield
        L11_2()
      end
      if A5_2 then
        L12_2 = A5_2
        L11_2 = A5_2.hide
        L11_2(L12_2)
      end
    end
  end
  A0_2.active_popup_align = nil
  A0_2.active_popup = nil
  L11_2 = A0_2.npc_popup
  L12_2 = L11_2
  L11_2 = L11_2.hide
  L11_2(L12_2)
  L11_2 = A0_2.npc_popup
  L12_2 = L11_2
  L11_2 = L11_2.wait_animation
  L11_2(L12_2)
  A1_2.forwarded = false
  L11_2 = A1_2.delegate
  L12_2 = L11_2
  L11_2 = L11_2.freeze
  L11_2(L12_2)
  L12_2 = A0_2
  L11_2 = A0_2.resume_battle
  L11_2(L12_2)
  A0_2.npc_message = false
end

L9_1.show_npc_caption = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.clicked = true
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.on_mouse_down
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_mouse_down = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = assert
  L5_2 = A0_2
  L4_2 = A0_2.find_hero_button
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "not found button "
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2._layout
  L4_2 = A0_2.popup_bottom
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = L3_2
  L7_2 = L0_1.format
  L8_2 = A1_2
  L7_2, L8_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.popup_bottom
  A0_2.active_popup = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L3_2.absoluteRect
    return L0_3
  end
  
  A0_2.active_popup_align = L4_2
end

L9_1.show_popup_bottom = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.active_popup
  if L1_2 then
    L1_2 = A0_2.active_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
    A0_2.active_popup = nil
  end
end

L9_1.hide_popup = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.pause_battle
  L1_2(L2_2)
end

L9_1.pause_battle = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.resume_battle
  L1_2(L2_2)
end

L9_1.resume_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time_label
  if L2_2 then
    L2_2 = A0_2.time_label
    L3_2 = L4_1.format_time
    L4_2 = A0_2.battle
    L4_2 = L4_2.model
    L4_2 = L4_2.time
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
end

L9_1.update = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.on_hero_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_hero_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.npc_message
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.check_can_cast_manual
  L4_2 = A1_2
  L2_2 = not L2_2 and L2_2
  return L2_2
end

L9_1.check_can_cast_manual = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.on_show_next_wave_btn
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_show_next_wave_btn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_hide_next_wave_btn
  L1_2(L2_2)
end

L9_1.on_hide_next_wave_btn = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = nil
  return L2_2
end

L9_1.create_command = L13_1

function L13_1(A0_2, A1_2)
end

L9_1.show_final_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_complete
  L1_2(L2_2)
end

L9_1.on_complete = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2()
    local L0_3, L1_3
    A0_2.clicked = true
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.can_cast
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.allow_manual_cast
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = A1_2
        L1_3 = L0_3
        L0_3 = L0_3.get_hero
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A1_2
          A0_2._active_use_hero_button = L0_3
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    A0_2._active_use_hero_button = nil
    L3_3 = A1_2
    L4_3 = L3_3
    L3_3 = L3_3.get_hero
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.allow_manual_cast
      L3_3 = L3_3(L4_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.check_can_cast_manual
        L5_3 = A1_2
        L6_3 = L5_3
        L5_3 = L5_3.get_hero
        L5_3 = L5_3(L6_3)
        L5_3 = L5_3.model
        L3_3 = L3_3(L4_3, L5_3)
        if L3_3 then
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.on_hero_click
          L5_3 = A1_2
          L6_3 = L5_3
          L5_3 = L5_3.get_hero
          L5_3 = L5_3(L6_3)
          L5_3 = L5_3.model
          L3_3(L4_3, L5_3)
          L3_3 = A1_2
          L4_3 = L3_3
          L3_3 = L3_3.use
          L3_3(L4_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.set_hero_button_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = L3_1.instance
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.thread
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.pause_window
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    A0_2.pause_window = nil
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_music
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.root_thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = A0_2.battle
    L2_3 = L2_3.thread
    L0_3(L1_3, L2_3)
    L0_3 = application
    L0_3 = L0_3.thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    L2_3 = L3_1.instance
    L2_3 = L2_3.tutorial
    L2_3 = L2_3.thread
    L0_3(L1_3, L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.process_pause_window = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.active_popup_align
  if L1_2 then
    L1_2 = A0_2.active_popup
    if L1_2 then
      L1_2 = A0_2.active_popup
      L2_2 = L1_2
      L1_2 = L1_2.realign
      L3_2 = A0_2.active_popup_align
      L3_2 = L3_2()
      L1_2(L2_2, L3_2)
    end
  end
end

L9_1.on_screen_resize = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.npc_battle_dialog
  if not L2_2 then
    L2_2 = require
    L3_2 = "battle.battle_dialog"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "_Main"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/battle/dialog_battle_popup.layout"
    L8_2 = ""
    L9_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L6_2 = A0_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A0_2.npc_battle_dialog = L4_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.pause_battle
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.parse_dialog_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.drop_down_heroes_for_dialog
  L3_2(L4_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.wait_close
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.drop_up_heroes_for_dialog
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.resume_battle
  L3_2(L4_2)
end

L9_1.show_dialog = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = A1_2.hero
  L3_2.hero = L4_2
  L4_2 = A1_2.enemy
  L3_2.enemy = L4_2
  L4_2 = TRSTR
  L4_2 = L4_2["tutorial.open_campaign.boss_speech"]
  L3_2.text = L4_2
  L4_2 = TRSTR
  L5_2 = "hero."
  L6_2 = A1_2.enemy
  L6_2 = L6_2.def
  L6_2 = L6_2.id
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.name = L4_2
  L3_2.is_hero = false
  L4_2 = A1_2.enemy
  L3_2.speker = L4_2
  L2_2[1] = L3_2
  L4_2 = {}
  L5_2 = A1_2.hero
  L4_2.hero = L5_2
  L5_2 = A1_2.enemy
  L4_2.enemy = L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["tutorial.open_campaign.thunder_speech"]
  L4_2.text = L5_2
  L5_2 = TRSTR
  L6_2 = "hero."
  L7_2 = A1_2.hero
  L7_2 = L7_2.def
  L7_2 = L7_2.id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.name = L5_2
  L4_2.is_hero = true
  L5_2 = A1_2.hero
  L4_2.speker = L5_2
  L2_2[2] = L4_2
  return L2_2
end

L9_1.parse_dialog_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.delegate
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.LocalToGlobal
  L4_2 = A1_2.delegate
  L5_2 = L4_2
  L4_2 = L4_2.get_speech_pos
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = A0_2.npc_popup_d
  if not L3_2 then
    L3_2 = require
    L4_2 = "battle.dialog_popup"
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "_Main"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_2
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/battle/npc_popup.layout"
    L9_2 = ""
    L10_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L5_2 = L5_2(L6_2)
    A0_2.npc_popup_d = L5_2
  end
  L3_2 = A0_2.npc_popup_d
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2.delegate
    L0_3 = L0_3.root
    L1_3 = L0_3
    L0_3 = L0_3.LocalToGlobal
    L2_3 = A1_2.delegate
    L3_3 = L2_3
    L2_3 = L2_3.get_speech_pos
    L2_3, L3_3 = L2_3(L3_3)
    return L0_3(L1_3, L2_3, L3_3)
  end
  
  A0_2.active_popup_align = L3_2
  L3_2 = A0_2.npc_popup_d
  A0_2.active_popup = L3_2
end

L9_1.on_start_npc_dialog = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.npc_popup_d
  if L1_2 then
    L1_2 = A0_2.npc_popup_d
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
    A0_2.active_popup_align = nil
    A0_2.active_popup = nil
  end
end

L9_1.on_end_npc_dialog = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.top
  L12_1.heroes = L3_2
  L3_2 = L2_2.top
  L12_1.heroes_bg = L3_2
  L3_2 = L7_1.hide_down
  L4_2 = L1_2
  L5_2 = L10_1
  L3_2(L4_2, L5_2)
  L3_2 = L7_1.hide_down
  L4_2 = L2_2
  L5_2 = L10_1
  L3_2(L4_2, L5_2)
  L3_2 = L0_1.pause
  L4_2 = L10_1
  L3_2(L4_2)
end

L9_1.drop_down_heroes_for_dialog = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L12_1
  if L3_2 then
    L3_2 = L12_1.heroes
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L1_2.left
      L5_2 = L12_1.heroes
      L3_2 = L3_2(L4_2, L5_2)
      L1_2.position = L3_2
    end
  end
  L3_2 = L12_1
  if L3_2 then
    L3_2 = L12_1.heroes_bg
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.IntPoint
      L4_2 = L2_2.left
      L5_2 = L12_1.heroes_bg
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.position = L3_2
    end
  end
  L3_2 = {}
  L12_1 = L3_2
  L3_2 = L7_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1
  L3_2(L4_2, L5_2)
  L3_2 = L7_1.show_drop_up
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L10_1
  L3_2(L4_2, L5_2)
end

L9_1.drop_up_heroes_for_dialog = L13_1

function L13_1(A0_2)
  local L1_2
end

L9_1.load_profile_settings = L13_1

function L13_1(A0_2)
  local L1_2
end

L9_1.save_profile_speedup = L13_1

function L13_1(A0_2)
  local L1_2
end

L9_1.save_profile_autoplay = L13_1
return L9_1
