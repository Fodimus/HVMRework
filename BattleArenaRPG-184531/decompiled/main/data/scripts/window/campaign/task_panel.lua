local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.chest"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = L1_1.instance
  L0_2 = L0_2.available
  L1_2 = L0_2
  L0_2 = L0_2.get_campaign_task
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = L2_1.campaign_tasks
    L1_2 = L1_2.by_id_sorted
    L2_2 = L2_1.campaign_tasks
    L2_2 = L2_2.by_id_sorted
    L2_2 = #L2_2
    L1_2 = L1_2[L2_2]
    L2_2 = L1_2.stage_def
    L2_2 = L2_2.chapter_id
    L3_2 = L1_2.stage_def
    L3_2 = L3_2.level
    L4_2 = L1_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.stages
    L5_2 = L4_2
    L4_2 = L4_2.get_chest_collected
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = false
    L6_2 = not L4_2
    return L5_2, L6_2
  end
  L1_2 = L0_2
  L2_2 = nil
  return L1_2, L2_2
end

L5_1.check_state = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A2_2
  L3_2(L4_2)
  A0_2._root = A1_2
  A0_2._scene = A2_2
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseButtonPressed
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_task_panel_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.check_state
  L1_2, L2_2 = L1_2()
  if L1_2 then
    L3_2 = "task_"
    L4_2 = L1_2
    L3_2 = L3_2 .. L4_2
    A0_2._state = L3_2
  elseif L2_2 then
    A0_2._state = "chest"
  else
    A0_2._state = nil
    L4_2 = A0_2
    L3_2 = A0_2.hide
    L3_2(L4_2)
  end
end

L5_1.update_state = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._state
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
  L2_2 = A0_2._state
  if L2_2 then
    L2_2 = A0_2._state
    if L2_2 ~= L1_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_2 = string
  L2_2 = L2_2.find
  L3_2 = A0_2._state
  L4_2 = "task"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_task_visual
    L2_2(L3_2)
  else
    L2_2 = A0_2._state
    if L2_2 == "chest" then
      L3_2 = A0_2
      L2_2 = A0_2.setup_chest_visual
      L2_2(L3_2)
    end
  end
end

L5_1.update_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_campaign_task
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.campaign_tasks
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2._root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "boss_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2._root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chest"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2._root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "boss_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.get_avatar_image
  L5_2 = L2_2.icon
  L4_2 = L4_2(L5_2)
  L3_2.image = L4_2
  L3_2 = A0_2._root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "task_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "task."
  L6_2 = L2_2.id
  L7_2 = ".descr"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
end

L5_1.setup_task_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.campaign_tasks
  L1_2 = L1_2.by_id_sorted
  L2_2 = L2_1.campaign_tasks
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.stage_def
  L2_2 = L2_2.chapter_id
  L3_2 = L1_2.stage_def
  L3_2 = L3_2.level
  L4_2 = A0_2._root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "boss_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.stages
  L5_2 = L4_2
  L4_2 = L4_2.get_stars_progress
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = ""
  if L4_2 < L5_2 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["stageselect.chest_info.complete"]
    L10_2 = L5_2 - L4_2
    L8_2.need_stars = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
  else
    L7_2 = TRSTR
    L8_2 = "campaign_task.ch_"
    L9_2 = L2_2
    L10_2 = ".level_"
    L11_2 = L3_2
    L12_2 = ".reward"
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L6_2 = L7_2[L8_2]
  end
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "task_descr"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L6_2
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = true
  L8_2 = A0_2.chest
  if not L8_2 then
    L8_2 = L4_1
    L8_2 = L8_2()
    L9_2 = L2_1.chapters
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L2_2]
    L10_2 = L9_2.levels
    L10_2 = L10_2.by_level
    L10_2 = L10_2[L3_2]
    L12_2 = L8_2
    L11_2 = L8_2.load
    L13_2 = {}
    L14_2 = assert
    L15_2 = L10_2.chest_type
    L14_2 = L14_2(L15_2)
    L13_2.type = L14_2
    L13_2.widget = L7_2
    L13_2.shadow = true
    L14_2 = {}
    L15_2 = L7_2.width
    L15_2 = L15_2 / 2
    L16_2 = L7_2.height
    L16_2 = L16_2 - 10
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.pos = L14_2
    L13_2.scale = 0.2
    L11_2(L12_2, L13_2)
    L12_2 = L8_2
    L11_2 = L8_2.play
    L13_2 = "chest_ready"
    L14_2 = true
    L11_2(L12_2, L13_2, L14_2)
    A0_2.chest = L8_2
  end
end

L5_1.setup_chest_visual = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
  L2_2 = A0_2._state
  if not L2_2 then
    return
  end
  L2_2 = string
  L2_2 = L2_2.find
  L3_2 = A0_2._state
  L4_2 = "task"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L1_1.instance
    L2_2 = L2_2.available
    L3_2 = L2_2
    L2_2 = L2_2.get_campaign_task
    L2_2 = L2_2(L3_2)
    L3_2 = L2_1.campaign_tasks
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L5_2 = A0_2
    L4_2 = A0_2.scroll_to_stage
    L6_2 = L3_2.stage_def
    L6_2 = L6_2.chapter_id
    L7_2 = L3_2.stage_id
    L4_2(L5_2, L6_2, L7_2)
  else
    L2_2 = A0_2._state
    if L2_2 == "chest" then
      L2_2 = L2_1.campaign_tasks
      L2_2 = L2_2.by_id_sorted
      L3_2 = L2_1.campaign_tasks
      L3_2 = L3_2.by_id_sorted
      L3_2 = #L3_2
      L2_2 = L2_2[L3_2]
      L3_2 = L2_2.stage_def
      L3_2 = L3_2.chapter_id
      L4_2 = L2_2.stage_def
      L4_2 = L4_2.level
      L5_2 = L1_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.stages
      L6_2 = L5_2
      L5_2 = L5_2.get_stars_progress
      L7_2 = L3_2
      L8_2 = L4_2
      L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 < L6_2 then
        L7_2 = L2_1.chapters
        L7_2 = L7_2.by_id
        L7_2 = L7_2[L3_2]
        L8_2 = L7_2.levels
        L8_2 = L8_2.by_level
        L8_2 = L8_2[L4_2]
        L9_2 = nil
        L10_2 = ipairs
        L11_2 = L8_2.stages
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L1_1.instance
          L15_2 = L15_2.model
          L15_2 = L15_2.stages
          L16_2 = L14_2.id
          L15_2 = L15_2[L16_2]
          L16_2 = L15_2.stars
          if L16_2 < 3 then
            L9_2 = L14_2.id
            break
          end
        end
        if L9_2 then
          L11_2 = A0_2
          L10_2 = A0_2.scroll_to_stage
          L12_2 = L3_2
          L13_2 = L9_2
          L10_2(L11_2, L12_2, L13_2)
        else
          L11_2 = A0_2
          L10_2 = A0_2.scroll_to_chest
          L12_2 = L3_2
          L10_2(L11_2, L12_2)
        end
      else
        L8_2 = A0_2
        L7_2 = A0_2.scroll_to_chest
        L9_2 = L3_2
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L5_1.on_task_panel_click = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._scene
  L2_2 = L2_2.scene_state
  L2_2.chapter_id = A1_2
  L2_2 = A0_2._scene
  L2_2 = L2_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.show_chapter
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scene
  L2_2 = L2_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.scroll_to_chest
  L2_2(L3_2)
end

L5_1.scroll_to_chest = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._scene
  L3_2 = L3_2.scene_state
  L3_2.chapter_id = A1_2
  L3_2 = A0_2._scene
  L3_2 = L3_2.select_stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.show_chapter
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._scene
  L3_2 = L3_2.select_stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.highlight_by_stage_id
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L5_1.scroll_to_stage = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._root
  L1_2.visible = false
end

L5_1.hide = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._state = nil
  L1_2 = A0_2.chest
  if L1_2 then
    L1_2 = A0_2.chest
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
  L1_2 = A0_2._root
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._root
    L1_2(L2_2, L3_2)
  end
end

L5_1.discard = L6_1
return L5_1
