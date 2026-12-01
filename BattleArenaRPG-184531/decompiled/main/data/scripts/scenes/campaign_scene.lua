local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_with_transition"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.money_get"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.heroes_info.heroes_info_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.campaign.select_stage_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.inventory.modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.quests.quests_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.resource_drop_label"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "map.campaign_map"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.time"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.utils"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "utils.animation"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.campaign.task_panel"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "client.actions.special_actions"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "platform.social"
L22_1 = L22_1(L23_1)
L23_1 = L0_1.class
L24_1 = L3_1
L23_1 = L23_1(L24_1)
L23_1.name = "CampaignScene"
L23_1.one_on_stack = true
L23_1.is_static_scene = true
L24_1 = nil

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L9_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get_all
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = nil
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.active
    if L12_2 then
      L12_2 = pairs
      L13_2 = L11_2.def
      L13_2 = L13_2.building
      if not L13_2 then
        L13_2 = {}
      end
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        if L16_2 == A1_2 then
          L6_2 = L11_2
          break
        end
      end
    end
  end
  if L6_2 then
    L7_2 = A0_2.energy_label
    if L7_2 then
      L7_2 = L6_2.name
      A0_2.action = L7_2
      A2_2.visible = true
      L7_2 = L6_2.end_at
      L7_2 = L7_2 - L4_2
      L9_2 = A2_2
      L8_2 = A2_2.findWidget
      L10_2 = "label"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L17_1.timediff_tostring
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2.caption = L9_2
      L10_2 = A2_2
      L9_2 = A2_2.findWidget
      L11_2 = "action_notification_text"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L18_1.get_action_notification_text
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L9_2.caption = L10_2
      L9_2 = L8_1
      L10_2 = MyGUI
      L10_2 = L10_2.LayoutManager
      L10_2 = L10_2.getInstancePtr
      L10_2 = L10_2()
      L11_2 = L10_2
      L10_2 = L10_2.loadLayout
      L12_2 = "ui/common/baloon_title.layout"
      L13_2 = ""
      L14_2 = A0_2.root
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = L10_2[1]
      L9_2 = L9_2(L10_2)
      A0_2.timer_popup = L9_2
    end
  end
end

L23_1.configure_timer_label = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.action
  if L1_2 then
    L1_2 = L9_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L9_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = A0_2.action
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "action_timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.active
    if not L4_2 then
      L3_2.visible = false
      A0_2.action = nil
      return
    end
    L4_2 = L2_2.end_at
    L4_2 = L4_2 - L1_2
    L6_2 = L3_2
    L5_2 = L3_2.findWidget
    L7_2 = "label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L17_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
end

L23_1.update_timer = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.tutor_quests = L2_2
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L23_1
  L2_2(L3_2, L4_2)
end

L23_1._init = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L2_2.name = "ui/campaign/scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.name = "select_stage_layout"
  L6_2.layout = "ui/campaign/chapter_stages_popup.layout"
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/campaign/task_panel.layout"
  L8_2 = {}
  L8_2.container = "_Main"
  L8_2.layout = "ui/tutorial/exit_btn_mini.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = L9_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.is_show_video_buttons
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_video_mode
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_music
  L2_2(L3_2)
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.map
    if L2_2 then
      goto lbl_45
    end
  end
  L2_2 = L16_1
  L2_2 = L2_2()
  ::lbl_45::
  A0_2.map = L2_2
  L2_2 = A0_2.map
  L2_2.delegate = A0_2
  L2_2 = false
  if A1_2 then
    L3_2 = A1_2.map
    if L3_2 then
      A1_2 = nil
      L2_2 = true
    end
  end
  L3_2 = A0_2.map
  L4_2 = A0_2.root_container
  L3_2.root_container = L4_2
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.map
  L5_2 = L5_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.map
  L4_2 = L3_2
  L3_2 = L3_2.present
  L3_2(L4_2)
  L3_2 = L7_1.setup_mouse_handling
  L4_2 = A0_2.gui
  L5_2 = A0_2.map
  L3_2(L4_2, L5_2)
  L3_2 = assert
  L4_2 = A0_2.gui_subitems
  L4_2 = L4_2.select_stage_layout
  L3_2 = L3_2(L4_2)
  L4_2 = L11_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  A0_2.select_stage_gui = L4_2
  L4_2 = A0_2.select_stage_gui
  L4_2.scene = A0_2
  L4_2 = A0_2.root_thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2.select_stage_gui
  L6_2 = L6_2.thread
  L4_2(L5_2, L6_2)
  A0_2.time = 0
  L4_2 = L15_1
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "add_energy_label_button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.energy_label = L4_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "action_timer"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L7_2 = A0_2
  L6_2 = A0_2.configure_timer_label
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L5_1.configure_energy_label
  L7_2 = A0_2.energy_label
  L6_2(L7_2)
  L6_2 = A0_2.scene_state
  L6_2 = L6_2.is_empty
  if L6_2 then
    if A1_2 then
      L6_2 = A0_2.scene_state
      L7_2 = A1_2.stage_id
      L6_2.highligt_stage_id = L7_2
      L7_2 = A0_2
      L6_2 = A0_2.open_and_highligt_concrete_stage
      L6_2(L7_2)
    elseif not L2_2 then
      L7_2 = A0_2
      L6_2 = A0_2.open_last_chapter
      L6_2(L7_2)
    end
    L6_2 = ui_event_sound
    L7_2 = "battle_start"
    L6_2(L7_2)
  else
    if A1_2 then
      L6_2 = A1_2.battle_type
      if L6_2 then
        L6_2 = A1_2.battle_type
        if L6_2 == "campaign" then
          L7_2 = A0_2
          L6_2 = A0_2.restore_state
          L8_2 = false
          L6_2 = L6_2(L7_2, L8_2)
          if L6_2 then
            L6_2 = A1_2.stage_id
            if L6_2 then
              L7_2 = A0_2
              L6_2 = A0_2.animate_stage_end
              L8_2 = A1_2
              L6_2(L7_2, L8_2)
            end
          end
          L6_2 = A1_2.boss_id
          if L6_2 then
            L7_2 = A0_2
            L6_2 = A0_2.animate_boss_end
            L8_2 = A1_2
            L6_2(L7_2, L8_2)
          end
      end
    end
    else
      L7_2 = A0_2
      L6_2 = A0_2.restore_state
      L8_2 = true
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L5_1.create_notification_helper
  L7_2 = A0_2.gui
  L8_2 = {}
  L9_2 = "heroes"
  L10_2 = "items"
  L11_2 = "chat"
  L12_2 = "quests"
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2._btns_notification = L6_2
  L6_2 = {}
  A0_2._special_actions = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.check_isometric_quests
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_gui
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_new
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.create_task_lable
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.check_quests
  L6_2(L7_2)
end

L23_1.present = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tutor_uncomplete
  if not L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.on_update
    L1_2(L2_2)
  end
  L1_2 = A0_2.action
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_timer
    L1_2(L2_2)
  end
  L1_2 = A0_2.energy_label
  if L1_2 then
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_visible_actions
  L1_2(L2_2)
end

L23_1.update_gui = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
    A0_2._tutor_uncomplete = nil
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.setup_notification
    L1_2(L2_2)
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
    A0_2._tutor_uncomplete = true
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.hide_notification
    L1_2(L2_2)
  end
end

L23_1.update_new = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.scene_state
  L2_2.chapter_id = A1_2
  L2_2 = A0_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.show_chapter
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.highlight_last_available
  L2_2(L3_2)
end

L23_1.show_chapter_stages = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = assert
  L2_2 = A0_2.scene_state
  L2_2 = L2_2.highligt_stage_id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.show_stage
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = 0.45
    L0_3(L1_3)
    L0_3 = A0_2.select_stage_gui
    L1_3 = L0_3
    L0_3 = L0_3.highlight_selected
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scene_state
  L3_2 = A0_2.select_stage_gui
  L3_2 = L3_2.chapter_id
  L2_2.chapter_id = L3_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.move_to_building
  L4_2 = A0_2.scene_state
  L4_2 = L4_2.chapter_id
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_selected
  L4_2 = A0_2.scene_state
  L4_2 = L4_2.chapter_id
  L2_2(L3_2, L4_2)
end

L23_1.open_and_highligt_concrete_stage = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.stages
  L2_2 = L1_2
  L1_2 = L1_2.get_current_chapter
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.move_to_building
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L23_1.open_last_chapter = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 1
  L3_2 = L9_1.instance
  L4_2 = ipairs
  L5_2 = L2_1.chapters
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.levels
    L9_2 = L9_2[A1_2]
    L9_2 = L9_2.stages
    L9_2 = L9_2[1]
    L9_2 = L9_2.id
    L10_2 = L3_2.model
    L10_2 = L10_2.stages
    L10_2 = L10_2[L9_2]
    L11_2 = L10_2
    L10_2 = L10_2.is_available
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = L3_2.model
      L10_2 = L10_2.stages
      L10_2 = L10_2[L9_2]
      L11_2 = L10_2
      L10_2 = L10_2.is_unlocked
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L2_2 = L8_2.id
      end
    end
  end
  L4_2 = A0_2.map
  L5_2 = L4_2
  L4_2 = L4_2.move_to_building
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L23_1.open_last_chapter_by_hard = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.bosses
  L4_2 = L3_2
  L3_2 = L3_2.get_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.bosses
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.chapter
  L5_2 = A0_2.map
  L6_2 = L5_2
  L5_2 = L5_2.move_to_building
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L23_1.open_boss_chapter = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L2_2 = A0_2
  L1_2 = A0_2.store_state
  L1_2(L2_2)
  L1_2 = A0_2.energy_label
  if L1_2 then
    L1_2 = A0_2.energy_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2._campaign_tasks_anim
  if L1_2 then
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._campaign_tasks_anim
    L1_2(L2_2, L3_2)
    A0_2._campaign_tasks_anim = nil
  end
  L1_2 = A0_2._task_panel
  if L1_2 then
    L1_2 = A0_2._task_panel
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2._task_panel = nil
  end
  L1_2 = pairs
  L2_2 = A0_2._special_actions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2._special_actions = L1_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L23_1.discard = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = {}
  L1_2.stage_popup = L2_2
  L2_2 = {}
  L1_2.map = L2_2
  L24_1 = L1_2
  L1_2 = A0_2.select_stage_gui
  L2_2 = L1_2
  L1_2 = L1_2.store_state
  L3_2 = L24_1.stage_popup
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.store_state
  L3_2 = L24_1.map
  L1_2(L2_2, L3_2)
end

L23_1.store_state = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = false
  L3_2 = A0_2.scene_state
  L3_2.chapter_id = nil
  L3_2 = L24_1
  if L3_2 then
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.restore_state
    L5_2 = L24_1.map
    L3_2(L4_2, L5_2)
    L3_2 = L24_1.stage_popup
    L3_2 = L3_2.stages
    if L3_2 then
      L3_2 = A0_2.select_stage_gui
      L4_2 = L3_2
      L3_2 = L3_2.restore_state
      L5_2 = L24_1.stage_popup
      L6_2 = A1_2
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = A0_2.scene_state
      L4_2 = A0_2.select_stage_gui
      L4_2 = L4_2.chapter_id
      L3_2.chapter_id = L4_2
      L2_2 = true
    end
  end
  L3_2 = A0_2.scene_state
  L3_2 = L3_2.chapter_id
  if L3_2 then
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.set_selected
    L5_2 = A0_2.scene_state
    L5_2 = L5_2.chapter_id
    L3_2(L4_2, L5_2)
  end
  return L2_2
end

L23_1.restore_state = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene_state
  L1_2.chapter_id = nil
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reset_selected
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.advisor_on_modal_changed
  L1_2(L2_2)
end

L23_1.on_select_stage_gui_closed = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.update = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "tutorial_complete" then
      L7_2 = L6_2.line
      if L7_2 == "intro" then
        L8_2 = A0_2
        L7_2 = A0_2.show_campaign_tasks_anim
        L7_2(L8_2)
      end
    end
  end
  L2_2 = A0_2._task_panel
  if L2_2 then
    L2_2 = A0_2._task_panel
    L3_2 = L2_2
    L2_2 = L2_2.update_data
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_visible_actions
  L2_2(L3_2)
end

L23_1.process_events = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L9_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L1_2.model
  L3_2 = L3_2.stages
  L5_2 = L2_2
  L4_2 = L2_2.get_max_chapter
  L6_2 = 1
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = pairs
  L6_2 = L2_1.stages
  L6_2 = L6_2.by_id
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.chapter_id
    if L10_2 == L4_2 then
      L10_2 = L9_2.level
      if L10_2 == 1 then
        L10_2 = L9_2.id
        L10_2 = L3_2[L10_2]
        L11_2 = L10_2
        L10_2 = L10_2.is_completed
        L10_2 = L10_2(L11_2)
        if not L10_2 then
          return L4_2
        end
      end
    end
  end
end

L23_1.get_uncomplete_chapter = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L23_1.open_heroes_window = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.open_heroes_window
  L1_2(L2_2)
end

L23_1.on_heroes_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L23_1.on_items_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L23_1.on_quests_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L5_1.add_energy
  L1_2()
end

L23_1.on_add_energy_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L5_1.add_energy
  L1_2()
end

L23_1.on_add_energy_button_label_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L12_1.check_and_show_window
  L1_2()
end

L23_1.on_chat_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L23_1.on_close_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L23_1.on_back_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_energy_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.needMouse = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "back"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.needMouse = false
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "close"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.needMouse = false
  L2_2 = ipairs
  L3_2 = A0_2._btns_notification
  L3_2 = L3_2.notifications
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.needMouse = false
  end
  L2_2 = A0_2.select_stage_gui
  L2_2 = L2_2.root
  L2_2.needMouse = false
  L2_2 = A0_2.select_stage_gui
  L2_2 = L2_2.root
  L2_2.inheritsPick = false
  if A1_2 then
    if "select_stage_gui" == A1_2 then
      L2_2 = A0_2.select_stage_gui
      L2_2 = L2_2.root
      L2_2.needMouse = true
      L2_2 = A0_2.select_stage_gui
      L2_2 = L2_2.root
      L2_2.inheritsPick = true
    else
      L2_2 = A0_2.gui
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.needMouse = true
    end
  end
end

L23_1.lock_buttons = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_energy_label_button"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.needMouse = true
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "back"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.needMouse = true
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.needMouse = true
  L1_2 = A0_2.select_stage_gui
  L1_2 = L1_2.root
  L1_2.needMouse = true
  L1_2 = A0_2.select_stage_gui
  L1_2 = L1_2.root
  L1_2.inheritsPick = true
  L1_2 = ipairs
  L2_2 = A0_2._btns_notification
  L2_2 = L2_2.notifications
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.needMouse = true
  end
end

L23_1.unlock_buttons = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L23_1.on_screen_resize = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = {}
  L4_2 = L0_1.create_signal
  L4_2 = L4_2()
  L3_2._end = L4_2
  L4_2 = A0_2.root_thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.select_stage_gui
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
    L0_3 = Sandbox
    L0_3 = L0_3.Vector2f
    L1_3 = application
    L1_3 = L1_3.size
    L1_3 = L1_3.width
    L2_3 = A0_2.select_stage_gui
    L2_3 = L2_3.root
    L2_3 = L2_3.width
    L1_3 = L1_3 - L2_3
    L1_3 = L1_3 / 2
    L2_3 = application
    L2_3 = L2_3.size
    L2_3 = L2_3.height
    L2_3 = L2_3 / 2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.set_selection_animated
    L3_3 = A1_2
    L4_3 = L0_3
    L5_3 = A2_2
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A2_2
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_chapter_stages
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
      L1_3 = A0_2.map
      L1_3.disable_manual_scroll = false
    end
    L1_3 = L3_2._end
    L2_3 = L1_3
    L1_3 = L1_3.Emmit
    L1_3(L2_3)
  end
  
  L4_2(L5_2, L6_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._end
    L2_3 = L1_3
    L1_3 = L1_3.Wait
    L1_3(L2_3)
  end
  
  L3_2.wait = L4_2
  return L3_2
end

L23_1.animate_select_chapter = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = {}
  L5_2 = L0_1.create_signal
  L5_2 = L5_2()
  L4_2._end = L5_2
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.select_stage_gui
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
    L0_3 = nil
    L1_3 = A3_2
    if not L1_3 then
      L1_3 = Sandbox
      L1_3 = L1_3.Vector2f
      L2_3 = application
      L2_3 = L2_3.size
      L2_3 = L2_3.width
      L3_3 = A0_2.select_stage_gui
      L3_3 = L3_3.root
      L3_3 = L3_3.width
      L2_3 = L2_3 - L3_3
      L2_3 = L2_3 / 2
      L3_3 = application
      L3_3 = L3_3.size
      L3_3 = L3_3.height
      L3_3 = L3_3 / 2
      L1_3 = L1_3(L2_3, L3_3)
      L0_3 = L1_3
    end
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.show_chapter_animation
    L3_3 = A1_2
    L4_3 = L0_3
    L5_3 = A2_2
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A2_2
    if L1_3 then
      L1_3 = L0_1.pause
      L2_3 = 0.2
      L1_3(L2_3)
      L1_3 = A0_2.map
      L2_3 = L1_3
      L1_3 = L1_3.set_selected
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
      L1_3 = L0_1.pause
      L2_3 = 0.2
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_chapter_stages
      L3_3 = A1_2
      L1_3(L2_3, L3_3)
      L1_3 = A0_2.map
      L1_3.disable_manual_scroll = false
    end
    L1_3 = L4_2._end
    L2_3 = L1_3
    L1_3 = L1_3.Emmit
    L1_3(L2_3)
  end
  
  L5_2(L6_2, L7_2)
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._end
    L2_3 = L1_3
    L1_3 = L1_3.Wait
    L1_3(L2_3)
  end
  
  L4_2.wait = L5_2
  return L4_2
end

L23_1.animate_open_chapter = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.stars
  if not L2_2 then
    L2_2 = A0_2.select_stage_gui
    L3_2 = L2_2
    L2_2 = L2_2.update_current
    L4_2 = A1_2.stage_id
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.select_stage_gui
  L3_2 = L2_2
  L2_2 = L2_2.get_stage_stars
  L4_2 = A1_2.stage_id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2.select_stage_gui
    L4_2 = L3_2
    L3_2 = L3_2.update_current
    L5_2 = A1_2.stage_id
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2.stars
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.new
    L11_2 = {}
    L12_2 = Sandbox
    L12_2 = L12_2.Sprite
    L12_2 = L12_2()
    L13_2 = images
    L13_2 = L13_2.icons
    L13_2 = L13_2.star
    L11_2.Image = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_2[L8_2]
    if not L11_2 then
      return
    end
    L12_2 = L11_2.enabled
    if not L12_2 then
      L12_2 = L6_1.play
      L13_2 = {}
      L13_2.modal = A0_2
      L13_2.count = 1
      L13_2.highligt_show = true
      L13_2.delay = L4_2
      L13_2.object = L10_2
      L13_2.start_scale = 2
      L13_2.start_pos = L9_2
      L14_2 = L7_1.absolute_center
      L15_2 = L11_2
      L14_2 = L14_2(L15_2)
      L13_2.end_pos = L14_2
      L14_2 = {}
      L15_2 = -100
      L16_2 = 100
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.delta = L14_2
      L13_2.time = 1
      L13_2.hide_time = 0.1
      
      function L14_2()
        local L0_3, L1_3
        L0_3 = L3_2
        L0_3 = L0_3 - 1
        L3_2 = L0_3
        L11_2.enabled = true
        L0_3 = ui_event_sound
        L1_3 = "snd_hit_punch_2"
        L0_3(L1_3)
      end
      
      L13_2.on_end = L14_2
      L12_2(L13_2)
      L4_2 = L4_2 + 0.2
      L3_2 = L3_2 + 1
    end
  end
  if 0 < L3_2 then
    L5_2 = A0_2.select_stage_gui
    L6_2 = L5_2
    L5_2 = L5_2.prepare_anim_ui
    L5_2(L6_2)
  end
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L3_2
      if L0_3 == 0 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.select_stage_gui
    L1_3 = L0_3
    L0_3 = L0_3.update_current
    L2_3 = A1_2.stage_id
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  if 0 < L3_2 then
    L5_2 = A0_2.root_thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L0_1.pause
      L1_3 = 0.5
      L0_3(L1_3)
      while true do
        L0_3 = A0_2._special_actions
        if L0_3 then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
      L0_3 = ipairs
      L1_3 = A0_2.tutor_quests
      if not L1_3 then
        L1_3 = {}
      end
      L0_3, L1_3, L2_3 = L0_3(L1_3)
      for L3_3, L4_3 in L0_3, L1_3, L2_3 do
        L5_3 = A0_2._special_actions
        L6_3 = L4_3.name
        L5_3 = L5_3[L6_3]
        L6_3 = L4_3.class
        L7_3 = L6_3
        L6_3 = L6_3.on_campaign_stage_end
        L8_3 = L5_3
        L6_3(L7_3, L8_3)
      end
    end
    
    L5_2(L6_2, L7_2)
  end
end

L23_1.animate_stage_end = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.drop_chest
  if not L2_2 then
    return
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.get_boss_chest
  L4_2 = A1_2.boss_id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.show_appearance
    L5_2 = {}
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = L2_2
      A0_2.chest_appearance = L0_3
    end
    
    L5_2.on_start = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_effects_scene
    L6_2 = L6_2(L7_2)
    L5_2.container = L6_2
    L6_2 = A1_2.drop_chest
    L6_2 = L6_2.pos
    L5_2.pos = L6_2
    L6_2 = A1_2.drop_chest
    L6_2 = L6_2.scale
    if not L6_2 then
      L6_2 = 0.4
    end
    L5_2.scale = L6_2
    
    function L6_2()
      local L0_3, L1_3
      A0_2.chest_appearance = nil
    end
    
    L5_2.on_end = L6_2
    L3_2(L4_2, L5_2)
  end
end

L23_1.animate_boss_end = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = L9_1.instance
  L2_2 = L2_2.tutorial
  L3_2 = L2_2
  L2_2 = L2_2.is_back_allowed
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.select_stage_gui
  L2_2 = L2_2.closed
  if not L2_2 then
    L2_2 = A0_2.select_stage_gui
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L23_1.on_back_pressed = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = require
  L4_2 = "window.campaign.battle_start_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.campaign.hero_choose_modal"
  L4_2 = L4_2(L5_2)
  A0_2.lock_adviser = true
  L5_2 = true
  while L5_2 do
    L5_2 = false
    L6_2 = L3_2
    L7_2 = {}
    L7_2.stage_id = A1_2
    L7_2.search_item = A2_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.wait_close
    L7_2(L8_2)
    L7_2 = L6_2.accepted
    if L7_2 then
      L7_2 = L4_2
      L8_2 = "campaign"
      L9_2 = {}
      L9_2.stage_id = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.wait_close
      L8_2(L9_2)
      L8_2 = L7_2.accepted
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.get_selected_list
        L8_2 = L8_2(L9_2)
        L10_2 = A0_2
        L9_2 = A0_2.do_play_battle
        L11_2 = A1_2
        L12_2 = L8_2
        L13_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
        if L9_2 then
          return
        end
      else
        L8_2 = L7_2.back_pressed
        if L8_2 then
          L5_2 = true
        end
      end
    end
  end
  A0_2.lock_adviser = nil
  L7_2 = A0_2
  L6_2 = A0_2.advisor_on_modal_changed
  L6_2(L7_2)
end

L23_1.start_battle = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_campaign_task
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_1.campaign_tasks
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.stage_id
    if L4_2 == A1_2 then
      return L3_2
    end
  end
  L4_2 = nil
  return L4_2
end

L23_1.find_dialog_for_battle = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.find_dialog_for_battle
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  if L4_2 then
    L6_2 = require
    L7_2 = "scenes.stage_battle_with_dialog_scene"
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  else
    L6_2 = require
    L7_2 = "scenes.stage_battle_scene"
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  end
  L6_2 = L1_1.start_stage_battle
  L7_2 = {}
  L7_2.stage_id = A1_2
  L7_2.heroes = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = L9_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = L5_2.send_start_stat
    L8_2 = L6_2
    L7_2(L8_2)
    L7_2 = L22_1.send_gameplay_event
    if L7_2 then
      L7_2 = L22_1.send_gameplay_event
      L8_2 = "start"
      L7_2(L8_2)
    end
    L7_2 = L4_1
    L8_2 = L7_2
    L7_2 = L7_2.present
    L9_2 = L5_2.name
    L10_2 = {}
    L10_2.stage_id = A1_2
    L10_2.heroes = A2_2
    L10_2.type = "campaign"
    L10_2.search_item = A3_2
    L10_2.dialog = L4_2
    L7_2(L8_2, L9_2, L10_2)
    A0_2.lock_adviser = nil
    L7_2 = true
    return L7_2
  else
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "failed start stage"
    L7_2(L8_2)
  end
end

L23_1.do_play_battle = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.select_stage_gui
  L2_2 = L2_2.closed
  if not L2_2 then
    L2_2 = A0_2.select_stage_gui
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
  L2_2 = require
  L3_2 = "window.campaign.boss_battle_start_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.campaign.boss_hero_choose_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "scenes.boss_battle_scene"
  L4_2 = L4_2(L5_2)
  A0_2.lock_adviser = true
  L5_2 = L9_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.bosses
  L7_2 = A1_2.id
  L6_2 = L6_2[L7_2]
  L8_2 = L6_2
  L7_2 = L6_2.get_level
  L7_2 = L7_2(L8_2)
  L8_2 = assert
  L10_2 = L6_2
  L9_2 = L6_2.get_level_def
  L11_2 = L7_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = L8_2.id
  L10_2 = A0_2.root_thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = true
    while L0_3 do
      L0_3 = false
      L1_3 = L2_2
      L2_3 = A1_2
      L1_3 = L1_3(L2_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted
      if L2_3 then
        L2_3 = L3_2
        L3_3 = {}
        L4_3 = L9_2
        L3_3.stage_id = L4_3
        L4_3 = L6_2.id
        L3_3.boss_id = L4_3
        L2_3 = L2_3(L3_3)
        L4_3 = L2_3
        L3_3 = L2_3.show
        L3_3(L4_3)
        L4_3 = L2_3
        L3_3 = L2_3.wait_close
        L3_3(L4_3)
        L3_3 = L2_3.accepted
        if L3_3 then
          L4_3 = L2_3
          L3_3 = L2_3.get_selected_list
          L3_3 = L3_3(L4_3)
          L4_3 = L1_1.start_boss_battle
          L5_3 = {}
          L6_3 = L9_2
          L5_3.stage_id = L6_3
          L5_3.heroes = L3_3
          L4_3 = L4_3(L5_3)
          L5_3 = L9_1.instance
          L6_3 = L5_3
          L5_3 = L5_3.execute
          L7_3 = L4_3
          L5_3 = L5_3(L6_3, L7_3)
          if L5_3 then
            L5_3 = L4_2.send_start_stat
            L6_3 = L4_3
            L5_3(L6_3)
            L5_3 = L22_1.send_gameplay_event
            if L5_3 then
              L5_3 = L22_1.send_gameplay_event
              L6_3 = "start"
              L5_3(L6_3)
            end
            L5_3 = L4_1
            L6_3 = L5_3
            L5_3 = L5_3.present
            L7_3 = L4_2.name
            L8_3 = {}
            L9_3 = L9_2
            L8_3.stage_id = L9_3
            L8_3.heroes = L3_3
            L8_3.type = "pve_boss"
            L9_3 = search_item
            L8_3.search_item = L9_3
            L5_3(L6_3, L7_3, L8_3)
            A0_2.lock_adviser = nil
            return
          else
            L5_3 = log
            L5_3 = L5_3.error
            L6_3 = "failed start stage"
            L5_3(L6_3)
          end
        else
          L3_3 = L2_3.back_pressed
          if L3_3 then
            L0_3 = true
          end
        end
      end
    end
    A0_2.lock_adviser = nil
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.advisor_on_modal_changed
    L1_3(L2_3)
  end
  
  L10_2(L11_2, L12_2)
end

L23_1.start_boss = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[boss]"
  L4_2 = "open chest"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.anim
  L3_2 = L9_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.bosses
  L4_2 = A1_2.boss_id
  L3_2 = L3_2[L4_2]
  L4_2 = L1_1.open_boss_chest
  L5_2 = {}
  L6_2 = A1_2.boss_id
  L5_2.boss_id = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = L4_2.chest
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L4_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = {}
    L14_2 = L12_2
    L13_2[1] = L14_2
    L7_2[L11_2] = L13_2
  end
  L8_2 = require
  L9_2 = "window.campaign.chest_opening_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.send_stat
  L10_2 = L4_2
  L11_2 = "boss_chest"
  L12_2 = {}
  L12_2.mechanics = "boss_chest"
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = require
  L10_2 = "window.campaign.boss_all_win_modal"
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.root_thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.get_absolute_position
    L0_3 = L0_3(L1_3)
    L1_3 = L8_2
    L2_3 = {}
    L3_3 = L6_2.type
    L2_3.type = L3_3
    L3_3 = L6_2.size
    L2_3.size = L3_3
    L3_3 = L6_2.league
    L2_3.league = L3_3
    L2_3.chest_pos = L0_3
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.get_scale
    L3_3 = L3_3(L4_3)
    L2_3.scale = L3_3
    L3_3 = L7_2
    L4_3 = L5_2
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.destroy
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2.map
    L3_3 = L2_3
    L2_3 = L2_3.update_boss
    L2_3(L3_3)
    L2_3 = L3_2
    L3_3 = L2_3
    L2_3 = L2_3.is_complete
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L2_3 = L9_2
      L3_3 = L3_2.def
      L3_3 = L3_3.icon
      L2_3 = L2_3(L3_3)
      L3_3 = L2_3
      L2_3 = L2_3.show
      L2_3(L3_3)
    end
  end
  
  L10_2(L11_2, L12_2)
end

L23_1.open_boss_chest = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2.layout
  L2_2 = L2_2.subitems
  L3_2 = {}
  L3_2.layout = "ui/campaign/video_buttons.layout"
  L1_2(L2_2, L3_2)
  
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.reset_selection
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.set_pos
    L3_3 = {}
    L3_3.x = 0
    L3_3.y = 0
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 2
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.scroll_to_building
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 0.5
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.select_building
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 3
    L1_3(L2_3)
  end
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.gui
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "video_buttons_root"
    L2_3 = L2_3(L3_3, L4_3)
    L2_3.visible = false
    L2_3 = A0_3.root_thread
    L3_3 = L2_3
    L2_3 = L2_3.AddThread
    
    function L4_3()
      local L0_4, L1_4
      while true do
        L0_4 = L1_2
        L1_4 = 7
        L0_4(L1_4)
      end
    end
    
    L2_3(L3_3, L4_3)
  end
  
  L23_1.on_video_to_ch7_MouseButtonClick = L2_2
end

L23_1.setup_video_mode = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "action_timer"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.timer_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = L1_2
  L5_2 = TRSTR
  L6_2 = "action."
  L7_2 = A0_2.action
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L23_1.on_action_timer_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._tutor_uncomplete
  if not L1_2 then
    L1_2 = L2_1.settings
    L1_2 = L1_2.campaign_task_available
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = A0_2._task_panel
  if L1_2 then
    L1_2 = A0_2._task_panel
    L2_2 = L1_2
    L1_2 = L1_2.update_data
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "task_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L20_1.check_state
  L2_2, L3_2 = L2_2()
  if L2_2 or L3_2 then
    L1_2.visible = true
    L4_2 = L20_1
    L5_2 = L1_2
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2._task_panel = L4_2
    L4_2 = A0_2._task_panel
    L5_2 = L4_2
    L4_2 = L4_2.update_data
    L4_2(L5_2)
  else
    L1_2.visible = false
  end
end

L23_1.create_task_lable = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L19_1.build_sequency
  L2_2 = {}
  L2_2.processor = nil
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L7_2 = A0_2.Color
  L6_2 = L6_2(L7_2)
  L5_2.Begin = 0.05
  L5_2.End = 1
  L5_2[1] = L6_2
  L4_2[1] = L5_2
  L3_2.time = 0.5
  L3_2[1] = L4_2
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.Thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.Start
  L2_2(L3_2)
  return L1_2
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._tutor_uncomplete
  if not L1_2 then
    L1_2 = L2_1.settings
    L1_2 = L1_2.campaign_task_available
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = A0_2._campaign_tasks_anim
  if L1_2 then
    return
  end
  
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.select_stage_gui
    L0_3 = L0_3.closed
    if not L0_3 then
      L0_3 = L9_1.instance
      L0_3 = L0_3.available
      L1_3 = L0_3
      L0_3 = L0_3.get_campaign_task
      L0_3 = L0_3(L1_3)
      L1_3 = L2_1.campaign_tasks
      L1_3 = L1_3.by_id
      L1_3 = L1_3[L0_3]
      L2_3 = A0_2.select_stage_gui
      L3_3 = L2_3
      L2_3 = L2_3.find_stage_element
      L4_3 = L1_3.stage_id
      return L2_3(L3_3, L4_3)
    end
  end
  
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    while true do
      L0_3 = A0_2.top_modal
      if not L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.select_stage_gui
    L0_3 = L0_3.closed
    if L0_3 then
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.on_chapter_selected
      L2_3 = 1
      L0_3(L1_3, L2_3)
      while true do
        L0_3 = A0_2.select_stage_gui
        L0_3 = L0_3.closed
        if not L0_3 then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
    end
    L0_3 = L1_2
    L0_3 = L0_3()
    if L0_3 then
      L0_3.visible = false
    end
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.find_building
    L3_3 = 1
    L1_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      A0_2._campaign_tasks_anim = nil
      return
    end
    L3_3 = L1_3
    L2_3 = L1_3.load_episodes
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show_episod_appear
    L2_3(L3_3)
    L2_3 = A0_2.map
    L3_3 = L2_3
    L2_3 = L2_3.chest_create_and_appear
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show_boss_appear
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = L0_1.pause
      L4_3 = 1
      L3_3(L4_3)
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.create_task_lable
    L3_3(L4_3)
    L3_3 = A0_2.gui
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "task_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L25_1
    L5_3 = L3_3
    L4_3(L5_3)
    L4_3 = L1_2
    L4_3 = L4_3()
    L0_3 = L4_3
    if L0_3 then
      L4_3 = L0_3.visible
      if not L4_3 then
        L0_3.visible = true
        L4_3 = A0_2.select_stage_gui
        L4_3 = L4_3.closed
        if not L4_3 and L0_3 then
          L4_3 = L25_1
          L5_3 = L0_3
          L4_3(L5_3)
        end
      end
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.update_visible_actions
    L4_3(L5_3)
    L4_3 = A0_2._special_actions
    L4_3 = L4_3.choose_side
    if L4_3 then
      L5_3 = L4_3._layout
      if L5_3 then
        L5_3 = L4_3._layout
        L6_3 = L5_3
        L5_3 = L5_3.findWidget
        L7_3 = "root_anim"
        L5_3 = L5_3(L6_3, L7_3)
        if L5_3 then
          L6_3 = L25_1
          L7_3 = L5_3
          L6_3(L7_3)
        end
      end
    end
    L5_3 = L0_1.pause
    L6_3 = 1.1
    L5_3(L6_3)
    L6_3 = L1_3
    L5_3 = L1_3.show_episod_anim_appear
    L5_3(L6_3)
    A0_2._campaign_tasks_anim = nil
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._campaign_tasks_anim = L2_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._campaign_tasks_anim
  L2_2(L3_2, L4_2)
end

L23_1.show_campaign_tasks_anim = L26_1
L26_1 = {}
L27_1 = "choose_side"
L28_1 = "campaign_bp"
L29_1 = "story_event"
L26_1[1] = L27_1
L26_1[2] = L28_1
L26_1[3] = L29_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2._special_actions
  if not L1_2 then
    return
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "actions_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "task_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if not L3_2 then
    L3_2 = L2_2.top
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = 70
  ::lbl_20::
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L1_2.left
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = L9_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = 0
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = L26_1
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L21_1[L11_2]
    L14_2 = L12_2
    L13_2 = L12_2.need_show_btn
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2._special_actions
    L14_2 = L14_2[L11_2]
    if L13_2 and not L14_2 then
      L15_2 = L12_2.create_gui_btn
      if L15_2 then
        L16_2 = L12_2
        L15_2 = L12_2.create_gui_btn
        L17_2 = L1_2
        L15_2 = L15_2(L16_2, L17_2)
        L14_2 = L15_2
        L16_2 = L14_2
        L15_2 = L14_2.update
        L18_2 = L12_2
        L17_2 = L12_2.get
        L17_2 = L17_2(L18_2)
        L18_2 = L4_2
        L15_2(L16_2, L17_2, L18_2)
        L15_2 = A0_2._special_actions
        L15_2[L11_2] = L14_2
        L6_2 = L6_2 + 1
        L5_2 = L5_2 + 1
    end
    elseif not L13_2 and L14_2 then
      L16_2 = L14_2
      L15_2 = L14_2.destroy
      L15_2(L16_2)
      L6_2 = L6_2 + 1
      L15_2 = A0_2._special_actions
      L15_2[L11_2] = nil
    elseif L13_2 and L14_2 then
      L16_2 = L14_2
      L15_2 = L14_2.update
      L18_2 = L12_2
      L17_2 = L12_2.get
      L17_2 = L17_2(L18_2)
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
      L5_2 = L5_2 + 1
    end
  end
  L7_2 = A0_2.tutor_quests
  L7_2 = #L7_2
  L8_2 = L7_2
  L9_2 = 1
  L10_2 = -1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2.tutor_quests
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.model
    L14_2 = L13_2
    L13_2 = L13_2.is_visible
    L13_2 = L13_2(L14_2)
    L14_2 = A0_2._special_actions
    L15_2 = L12_2.name
    L14_2 = L14_2[L15_2]
    if L13_2 and not L14_2 then
      L15_2 = L12_2.class
      L16_2 = L15_2
      L15_2 = L15_2.create_gui_btn
      L17_2 = L1_2
      L18_2 = L12_2.icon
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L14_2 = L15_2
      L16_2 = L14_2
      L15_2 = L14_2.update
      L17_2 = L12_2
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = A0_2._special_actions
      L16_2 = L12_2.name
      L15_2[L16_2] = L14_2
      L6_2 = L6_2 + 1
      L5_2 = L5_2 + 1
    elseif not L13_2 and L14_2 then
      L16_2 = L14_2
      L15_2 = L14_2.destroy
      L15_2(L16_2)
      L6_2 = L6_2 + 1
      L15_2 = A0_2._special_actions
      L16_2 = L12_2.name
      L15_2[L16_2] = nil
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = A0_2.tutor_quests
      L17_2 = L11_2
      L15_2(L16_2, L17_2)
    elseif L13_2 and L14_2 then
      L16_2 = L14_2
      L15_2 = L14_2.update
      L17_2 = L12_2
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
      L5_2 = L5_2 + 1
    end
  end
  L8_2 = 0 < L5_2
  L1_2.visible = L8_2
  if 0 < L6_2 then
    L8_2 = {}
    L9_2 = pairs
    L10_2 = A0_2._special_actions
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
    L9_2 = table
    L9_2 = L9_2.sort
    L10_2 = L8_2
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3._info
      if L2_3 then
        L2_3 = A0_3._info
        L2_3 = L2_3.priority
        if L2_3 then
          goto lbl_9
        end
      end
      L2_3 = 99
      ::lbl_9::
      L3_3 = A1_3._info
      if L3_3 then
        L3_3 = A1_3._info
        L3_3 = L3_3.priority
        if L3_3 then
          goto lbl_17
        end
      end
      L3_3 = 99
      ::lbl_17::
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    
    L9_2(L10_2, L11_2)
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = L12_2 - 1
      L15_2 = L15_2 * 54
      L16_2 = 0
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L13_2
      L15_2 = L13_2.set_pos
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
end

L23_1.update_visible_actions = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.change_active_tower
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L23_1.change_active_tower = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.select_stage_gui
  L4_2 = L4_2.root
  L4_2 = L4_2.width
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.map
  L4_2 = L3_2
  L3_2 = L3_2.start_enable_animation
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L23_1.animate_enable_minigame_tower = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.isometric_quests
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "exit"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  if L3_2 then
    L5_2 = L1_2.isometric_tutorial
    L6_2 = L5_2
    L5_2 = L5_2.add_quests_to_scene
    L7_2 = A0_2
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "event_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/isometric_tutorial/gui/icon_exit_1.nxi"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.image = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.findWidget
    L8_2 = "event_title"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["isometric_scene.caption"]
    L6_2.caption = L7_2
  end
end

L23_1.check_isometric_quests = L27_1

function L27_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = "quest_"
  L5_2 = A1_2._class_name
  L4_2 = L4_2 .. L5_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.tutor_quests
  L7_2 = {}
  L7_2.name = L4_2
  L7_2.class = A1_2
  L8_2 = A1_2._quest_model
  L7_2.model = L8_2
  L7_2.icon = A2_2
  L7_2.end_at = A3_2
  L8_2 = A1_2._quest_model
  L9_2 = L8_2
  L8_2 = L8_2.is_complete
  L8_2 = L8_2(L9_2)
  L7_2.need_notification = L8_2
  L5_2(L6_2, L7_2)
end

L23_1.add_tutor_quest = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.isometric_quests
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2.isometric_tutorial
    L4_2 = L3_2
    L3_2 = L3_2.get_quests_map_progress_data
    L3_2 = L3_2(L4_2)
    L4_2 = require
    L5_2 = "ui.scene_manager"
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.present
    L7_2 = "IsometricQuestlScene"
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L23_1.on_exit_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.tutor_quests
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.name
    if L6_2 == "quest_star" then
      L6_2 = L5_2.model
      L7_2 = L6_2
      L6_2 = L6_2.is_complete
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = L5_2.class
        L6_2 = L6_2.complete_show
        if not L6_2 then
          L6_2 = L5_2.class
          L7_2 = L9_1.instance
          L8_2 = L7_2
          L7_2 = L7_2.server_time
          L7_2 = L7_2(L8_2)
          L6_2.complete_show = L7_2
          L6_2 = L5_2.class
          L7_2 = L6_2
          L6_2 = L6_2.show_target_unit_modal
          L6_2(L7_2)
          L5_2.need_notification = true
          break
        end
      end
      L6_2 = L5_2.model
      L7_2 = L6_2
      L6_2 = L6_2.is_complete
      L6_2 = L6_2(L7_2)
      L5_2.need_notification = L6_2
      break
    end
  end
end

L23_1.check_quests = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.name
    if L2_2 ~= "IsometricTutorialScene" then
      L2_2 = A1_2.name
      if L2_2 ~= "IsometricQuestlScene" then
        goto lbl_11
      end
    end
    L2_2 = true
    return L2_2
  end
  ::lbl_11::
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.transition_effect
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L23_1.transition_effect = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = application
  L1_2 = L1_2._current_music
  if L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = L4_1.scenes_stack
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.name
    if L6_2 == "MainScene" then
      L6_2 = L5_2.music_theme
      if not L6_2 then
        L6_2 = application
        L7_2 = L6_2
        L6_2 = L6_2.play_music
        L8_2 = "sound/city_music.mp3"
        L6_2(L7_2, L8_2)
      end
      break
    end
  end
end

L23_1.check_music = L27_1
return L23_1
