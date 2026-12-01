local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "tutorial.base_stage"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.mr_stat"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._scene = "AssignmentsScene"
  A0_2.back_allow = false
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A1_2.model
    L2_2 = L2_2.assignments
    L3_2 = L2_2
    L2_2 = L2_2.have_generated_task
    return L2_2(L3_2)
  end
  L2_2 = false
  return L2_2
end

L6_1.check_start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._active = false
  L2_2 = L4_1.instance
  L2_2 = L2_2.advisor
  L2_2 = L2_2.fader
  if L2_2 then
    L2_2 = L4_1.instance
    L2_2 = L2_2.advisor
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L2_2(L3_2)
  end
  L2_2 = A0_2.npc_battle_dialog
  if L2_2 then
    L2_2 = A0_2.npc_battle_dialog
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L2_2(L3_2)
  end
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.Clear
  L2_2(L3_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[tutorial]"
  L4_2 = "interrupt stage "
  L5_2 = A0_2._line
  L6_2 = A0_2._stage
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.tutorial
  L3_2 = L2_2
  L2_2 = L2_2.recheck_line
  L4_2 = A0_2._line
  L2_2(L3_2, L4_2)
end

L6_1.interrupt = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.current_scene
  A0_2.scene = L1_2
  L2_2 = L1_1.current_scene
  L2_2 = L2_2.map
  L2_2 = L2_2.on_mouse_down
  L3_2 = L1_2.map
  
  function L4_2()
    local L0_3, L1_3
  end
  
  L3_2.on_mouse_down = L4_2
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = L1_2.map
    L1_3 = L2_2
    L0_3.on_mouse_down = L1_3
  end
  
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L0_3 = A0_2.scene
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L4_1.instance
    L0_3 = L0_3.advisor
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L4_1.instance
    L0_3 = L0_3.advisor
    L1_3 = L0_3
    L0_3 = L0_3.force_hide_pointer
    L0_3(L1_3)
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "unlock_assignments"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_battle_dialog
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["assignments.tutor_1"]
    L2_3.text = L3_3
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.scene
    L1_3 = L0_3
    L0_3 = L0_3.find_building_by_id
    L2_3 = 5
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.is_active
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L1_3 = A0_2.scene
      L2_3 = L1_3
      L1_3 = L1_3.find_active_task
      L1_3 = L1_3(L2_3)
      L0_3 = L1_3
    end
    L1_3 = L4_1.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.make_rect_task
    L3_3 = L0_3
    L4_3 = -25
    L5_3 = 15
    L6_3 = 40
    L7_3 = 50
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    L1_3 = L4_1.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.force_hide_pointer
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_battle_dialog
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["assignments.tutor_2"]
    L3_3.text = L4_3
    L1_3(L2_3, L3_3)
    L1_3 = A0_2.scene
    L1_3 = L1_3.gui
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "add_assignments_keys_label_button"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L4_1.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.hide_hole_widget
    L2_3(L3_3)
    L2_3 = L4_1.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.show
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = L4_1.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.force_hide_pointer
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_battle_dialog
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["assignments.tutor_3"]
    L4_3.text = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_2.scene
    L2_3 = L2_3.gui
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "resource_panel"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L2_3.absoluteRect
    L4_3 = {}
    L5_3 = math
    L5_3 = L5_3.floor
    L6_3 = L3_3.left
    L6_3 = L6_3 + 5
    L5_3 = L5_3(L6_3)
    L4_3.x = L5_3
    L5_3 = math
    L5_3 = L5_3.floor
    L6_3 = L3_3.top
    L5_3 = L5_3(L6_3)
    L4_3.y = L5_3
    L5_3 = math
    L5_3 = L5_3.floor
    L6_3 = L3_3.height
    L5_3 = L5_3(L6_3)
    L4_3.height = L5_3
    L5_3 = math
    L5_3 = L5_3.floor
    L6_3 = L3_3.width
    L6_3 = L6_3 - 80
    L6_3 = L6_3 * 2
    L6_3 = L6_3 / 3
    L5_3 = L5_3(L6_3)
    L4_3.width = L5_3
    L5_3 = L4_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.hide_hole_widget
    L5_3(L6_3)
    L5_3 = L4_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.make_rect_advice
    L7_3 = L4_3
    L5_3(L6_3, L7_3)
    L5_3 = L4_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.force_hide_pointer
    L5_3(L6_3)
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.show_battle_dialog
    L7_3 = {}
    L8_3 = TRSTR
    L8_3 = L8_3["assignments.tutor_4"]
    L7_3.text = L8_3
    L5_3(L6_3, L7_3)
    L5_3 = A0_2.scene
    L6_3 = L5_3
    L5_3 = L5_3.find_building_by_id
    L7_3 = 21
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L4_1.instance
    L6_3 = L6_3.advisor
    L7_3 = L6_3
    L6_3 = L6_3.hide_hole_widget
    L6_3(L7_3)
    L6_3 = L4_1.instance
    L6_3 = L6_3.advisor
    L7_3 = L6_3
    L6_3 = L6_3.make_rect_task
    L8_3 = L5_3
    L9_3 = -5
    L10_3 = 0
    L11_3 = 10
    L12_3 = 10
    L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
    L6_3 = L4_1.instance
    L6_3 = L6_3.advisor
    L7_3 = L6_3
    L6_3 = L6_3.force_hide_pointer
    L6_3(L7_3)
    L6_3 = A0_2
    L7_3 = L6_3
    L6_3 = L6_3.show_battle_dialog
    L8_3 = {}
    L9_3 = TRSTR
    L9_3 = L9_3["assignments.tutor_5"]
    L8_3.text = L9_3
    L6_3(L7_3, L8_3)
    L6_3 = A0_2.scene
    L7_3 = L6_3
    L6_3 = L6_3.find_building_by_id
    L8_3 = 20
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L4_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.hide_hole_widget
    L7_3(L8_3)
    L7_3 = L4_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.make_rect_task
    L9_3 = L6_3
    L10_3 = 5
    L11_3 = -15
    L12_3 = -80
    L13_3 = -40
    L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L7_3 = L4_1.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.force_hide_pointer
    L7_3(L8_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.show_battle_dialog
    L9_3 = {}
    L10_3 = TRSTR
    L10_3 = L10_3["assignments.tutor_6"]
    L9_3.text = L10_3
    L7_3(L8_3, L9_3)
    L7_3 = A0_2.scene
    L8_3 = L7_3
    L7_3 = L7_3.find_building_by_id
    L9_3 = 1
    L7_3 = L7_3(L8_3, L9_3)
    L8_3 = L4_1.instance
    L8_3 = L8_3.advisor
    L9_3 = L8_3
    L8_3 = L8_3.hide_hole_widget
    L8_3(L9_3)
    L8_3 = L4_1.instance
    L8_3 = L8_3.advisor
    L9_3 = L8_3
    L8_3 = L8_3.make_rect_task
    L10_3 = L7_3
    L11_3 = 0
    L12_3 = 0
    L13_3 = 0
    L14_3 = 0
    L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
    L8_3 = L4_1.instance
    L8_3 = L8_3.advisor
    L9_3 = L8_3
    L8_3 = L8_3.force_hide_pointer
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.show_battle_dialog
    L10_3 = {}
    L11_3 = TRSTR
    L11_3 = L11_3["assignments.tutor_7"]
    L10_3.text = L11_3
    L8_3(L9_3, L10_3)
    L8_3 = application
    L8_3 = L8_3.stat
    L9_3 = L8_3
    L8_3 = L8_3.send_event
    L10_3 = "tutorial"
    L11_3 = {}
    L12_3 = "unlock_assignments"
    L11_3.k1 = "start"
    L11_3[1] = L12_3
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = L4_1.instance
    L8_3 = L8_3.advisor
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    A0_2.npc_battle_dialog = nil
    L8_3 = A0_2.scene
    L9_3 = L8_3
    L8_3 = L8_3.unlock
    L8_3(L9_3)
    L8_3 = L3_2
    L8_3()
    L8_3 = L3_1
    L9_3 = L8_3
    L8_3 = L8_3.stat_whole_tutorial_done
    L8_3(L9_3)
    L8_3 = A0_2
    L9_3 = L8_3
    L8_3 = L8_3.complete
    L8_3(L9_3)
  end
  
  L4_2(L5_2, L6_2)
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L4_2 = L4_2[1]
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.active_skin
  if L5_2 then
    L5_2 = L5_1.skins
    L5_2 = L5_2.by_id
    L6_2 = L4_2.active_skin
    L5_2 = L5_2[L6_2]
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = nil
  ::lbl_19::
  if L5_2 then
    L6_2 = L5_2.icon
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = "HeroThunder"
  ::lbl_25::
  L3_2.hero_unit_name = L6_2
  L6_2 = A1_2.text
  L3_2.text = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["hero.1.name"]
  L3_2.name = L6_2
  L3_2.is_hero = true
  L2_2[1] = L3_2
  return L2_2
end

L6_1.parse_dialog_data = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.npc_battle_dialog
  if not L2_2 then
    L2_2 = require
    L3_2 = "battle.battle_dialog"
    L2_2 = L2_2(L3_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/battle/dialog_battle_popup.layout"
    L6_2 = ""
    L7_2 = nil
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = MyGUI
    L4_2 = L4_2.LayerManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.attachToLayerNode
    L6_2 = "TutorialPopups"
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = 240
    L7_2 = L4_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L5_2 = L2_2
    L6_2 = L3_2
    L7_2 = A0_2.scene
    L8_2 = nil
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A0_2.npc_battle_dialog = L5_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.parse_dialog_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.npc_battle_dialog
  L4_2 = L3_2
  L3_2 = L3_2.wait_close
  L3_2(L4_2)
end

L6_1.show_battle_dialog = L7_1
return L6_1
