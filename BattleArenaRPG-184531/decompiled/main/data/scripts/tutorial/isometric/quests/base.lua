local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2._ctx = A1_2
  L3_2 = A2_2.id
  A0_2.quest_id = L3_2
  L3_2 = A2_2.def
  A0_2.quest_def = L3_2
  A0_2._active = false
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.isometric_quests
  L4_2 = A0_2.quest_id
  L4_2 = L3_2[L4_2]
  A0_2._quest_model = L4_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._active
  return L1_2
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.ThreadsMgr
  L1_2 = L1_2()
  A0_2.thread = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.resetMouseCaptureWidget
  L1_2(L2_2)
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.resetMouseFocusWidget
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.thread
  L1_2(L2_2, L3_2)
  A0_2._active = true
  L2_2 = A0_2
  L1_2 = A0_2.preload_quest_data
  L1_2(L2_2)
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.preload_quest_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A1_2.name
    if L2_2 == "IsometricQuestlScene" then
      L2_2 = A1_2.battle
      if L2_2 then
        L2_2 = A1_2.battle
        L2_2 = L2_2.model
        if L2_2 then
          goto lbl_14
        end
      end
    end
  end
  do return end
  ::lbl_14::
  L2_2 = A1_2.battle
  L3_2 = L2_2.model
  L4_2 = A0_2.person
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.find_person_ally_unit
    L6_2 = A0_2.person
    L6_2 = L6_2.id
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L6_2 = L3_2
      L5_2 = L3_2.add_battle_ally_unit
      L7_2 = A0_2.person
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
      L5_2 = {}
      L4_2.quests = L5_2
      L4_2.direction = -1
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L4_2.quests
      L7_2 = A0_2
      L5_2(L6_2, L7_2)
    else
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L4_2.quests
      L7_2 = A0_2
      L5_2(L6_2, L7_2)
    end
    A0_2._quest_person = L4_2
  end
end

L3_1.load_quest_scene = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._dialog
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.finish_dialog
    L3_2 = A0_2._dialog
    L1_2(L2_2, L3_2)
  end
  A0_2._active = false
  L1_2 = A0_2._play_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._play_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._play_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._play_thread = nil
  end
  L1_2 = A0_2.thread
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2.thread = nil
  end
end

L3_1.complete = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = require
  L3_2 = "model.commands"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.isometric_quest_map_collect
  L3_2 = {}
  L3_2.data = A1_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L3_1.create_complete_command = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "model.commands"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.isometric_quest_map_collect
  L3_2 = {}
  L3_2.data = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.instance
  L5_2 = L3_2
  L4_2 = L3_2.execute
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L3_1.send_complete_command = L4_1

function L4_1()
  local L0_2, L1_2
  L0_2 = L1_1.current_scene
  while true do
    if L0_2 then
      L1_2 = L0_2.name
      if L1_2 == "IsometricQuestlScene" then
        L1_2 = L0_2.battle
        if L1_2 then
          L1_2 = L0_2.battle
          L1_2 = L1_2.model
          if L1_2 then
            break
          end
        end
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
    L0_2 = L1_1.current_scene
  end
end

L3_1.wait_quest_scene = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.current_scene
  L2_2 = L1_2.name
  if L2_2 ~= "IsometricQuestlScene" then
    return
  end
  L2_2 = L1_2.battle
  L2_2 = L2_2.model
  L3_2 = A0_2.available
  if not L3_2 then
    L3_2 = L2_2.nearest_poi
    if L3_2 then
      L3_2 = L2_2.nearest_poi
      if L3_2 ~= A0_2 then
        L3_2 = L2_2.nearest_poi
        L4_2 = L3_2
        L3_2 = L3_2.deactivate
        L3_2(L4_2)
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.activate
    L3_2(L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.update_nearest_interest_point
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L3_2 = L1_2.update_task_label
    L3_2(L4_2)
  else
    L4_2 = L1_2
    L3_2 = L1_2.show_task_panel
    L3_2(L4_2)
  end
end

L3_1.activate_task = L4_1

function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L1_1.current_scene
  L1_2 = L0_2.name
  if L1_2 ~= "IsometricQuestlScene" then
    return
  end
  L1_2 = L0_2.battle
  L1_2 = L1_2.model
  L2_2 = L1_2.nearest_poi
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.deactivate
    L3_2(L4_2)
    L4_2 = L0_2
    L3_2 = L0_2.hide_task_panel
    L3_2(L4_2)
  end
end

L3_1.deactivate_task = L4_1

function L4_1(A0_2)
  local L1_2
  while true do
    L1_2 = L1_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L1_2 = L1_1.current_scene
      L1_2 = L1_2.top_modal
      L1_2 = L1_2.is_a
      L1_2 = L1_2[A0_2]
      if L1_2 then
        L1_2 = L1_1.current_scene
        L1_2 = L1_2.top_modal
        return L1_2
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L3_1.wait_window = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = math
  L1_2 = L1_2.cos
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 * A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 - 1
  L1_2 = -L1_2
  L1_2 = L1_2 / 2
  return L1_2
end

L3_1.ease_in_out = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.position
  L2_2 = L2_2[1]
  L3_2 = A0_2.position
  L3_2 = L3_2[1]
  L2_2 = L2_2 - L3_2
  if 0 < L2_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = -1
  ::lbl_12::
  A0_2.direction = L3_2
  L4_2 = -L3_2
  A1_2.direction = L4_2
end

L3_1.turn_towards = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.after_taken = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_complete_person_click = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_not_started_person_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.main_hero
  L5_2 = A0_2._quest_person
  if not L5_2 or not L4_2 then
    return
  end
  L5_2 = L1_2.npc_popup
  L7_2 = L5_2
  L6_2 = L5_2.is_visible
  L6_2 = L6_2(L7_2)
  if L6_2 then
    return
  end
  L6_2 = A0_2._quest_person
  L1_2.speeker = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.set_align
  L8_2 = "right"
  L6_2(L7_2, L8_2)
  L5_2._show_timer = 2
  L6_2 = A0_2._quest_person
  L6_2 = L6_2.delegate
  L5_2.stable_speeker = L6_2
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2 % 5
  L8_2 = L1_2.speeker
  L9_2 = L8_2
  L8_2 = L8_2.show_tutor_popup
  L10_2 = L5_2
  L11_2 = TRSTR
  L12_2 = "isometric_quest.active_person.text_"
  L13_2 = L7_2
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L8_2(L9_2, L10_2, L11_2)
end

L3_1.on_active_person_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.current_scene
  L2_2 = L1_2.battle
  L3_2 = L2_2.model
  L4_2 = L3_2.main_hero
  if not A0_2 or not L4_2 then
    return
  end
  L5_2 = L1_2.npc_popup
  L7_2 = L5_2
  L6_2 = L5_2.is_visible
  L6_2 = L6_2(L7_2)
  if L6_2 then
    return
  end
  L1_2.speeker = A0_2
  L7_2 = L5_2
  L6_2 = L5_2.set_align
  L8_2 = "right"
  L6_2(L7_2, L8_2)
  L5_2._show_timer = 2
  L6_2 = A0_2.delegate
  L5_2.stable_speeker = L6_2
  L6_2 = L1_2.speeker
  L7_2 = L6_2
  L6_2 = L6_2.show_tutor_popup
  L8_2 = L5_2
  L9_2 = TRSTR
  L9_2 = L9_2["isometric_quest.complete_person.text"]
  L6_2(L7_2, L8_2, L9_2)
end

L3_1.on_person_click = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.on_quest_target_click = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_task_label_click = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.on_battle_win = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.add_quest_icon = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_gui_btn_click = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L0_1.class
  L4_2 = require
  L5_2 = "window.isometric_tutor.quests.gui_btn"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  A0_2.gui_btn = L3_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/tutorial/action_icon.layout"
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "image"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findSkinWidget
  L8_2 = "add_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if A2_2 then
    L7_2 = L2_1.split
    L8_2 = ","
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetImage
    L10_2 = "gamedata/art/"
    L11_2 = L7_2[1]
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.image = L8_2
    L8_2 = L7_2[2]
    if L8_2 then
      L8_2 = "gamedata/art/"
      L9_2 = L7_2[2]
      L8_2 = L8_2 .. L9_2
      L6_2.texture = L8_2
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.eventMouseButtonClick
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_gui_btn_click
    L0_3(L1_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.gui_btn
  L8_2 = A0_2
  L9_2 = L3_2
  return L7_2(L8_2, L9_2)
end

L3_1.create_gui_btn = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L3_1.get_start_position = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.on_campaign_stage_end = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2 or nil
  if A0_2 then
    L1_2 = L1_1.current_scene
    L1_2 = A0_2.name
    L1_2 = L1_2 == "IsometricQuestlScene"
  end
  return L1_2
end

L3_1.is_dialog_scene = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2._dialog
  if not L4_2 then
    L4_2 = A0_2._active
    if L4_2 then
      L4_2 = L3_1.is_dialog_scene
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  L4_2 = {}
  L4_2.scene = A1_2
  L5_2 = A1_2.battle
  L4_2.battle = L5_2
  L5_2 = A1_2.root_thread
  L4_2.owner = L5_2
  L5_2 = A1_2.gui
  L4_2.gui = L5_2
  A0_2._dialog = L4_2
  A0_2._on_animate_stage = true
  A1_2.lock_by_tutor_dialog = true
  L6_2 = A1_2
  L5_2 = A1_2.pause_battle
  L5_2(L6_2)
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A2_2
    L0_3()
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.finish_dialog
    L2_3 = L4_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2 = L5_2(L6_2)
  L4_2.thread = L5_2
  L5_2 = L4_2.owner
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.thread
  L5_2(L6_2, L7_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = A0_2._dialog
      L1_3 = L4_2
      if L0_3 ~= L1_3 then
        break
      end
      L0_3 = A0_2._active
      if not L0_3 then
        break
      end
      L0_3 = L3_1.is_dialog_scene
      L1_3 = A1_2
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        break
      end
      L0_3 = A1_2.gui
      L1_3 = L4_2.gui
      if L0_3 ~= L1_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.finish_dialog
    L2_3 = L4_2
    L0_3(L1_3, L2_3)
  end
  
  if A3_2 then
    L6_2 = L5_2
    L6_2()
  else
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L3_1.start_dialog = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._dialog
  if L2_2 ~= A1_2 then
    return
  end
  A0_2._dialog = nil
  L2_2 = A1_2.owner
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A1_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.Clear
  L2_2(L3_2)
  A0_2._on_animate_stage = nil
  L2_2 = A1_2.scene
  L2_2.lock_by_tutor_dialog = nil
  L2_2 = A1_2.battle
  L2_2.tutorial_move = nil
  L2_2 = A1_2.scene
  L2_2 = L2_2.battle
  L3_2 = A1_2.battle
  if L2_2 == L3_2 then
    L2_2 = A1_2.scene
    L3_2 = L2_2
    L2_2 = L2_2.end_pause_battle
    L2_2(L3_2)
  end
end

L3_1.finish_dialog = L4_1
return L3_1
