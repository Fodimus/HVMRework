local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.military_missions.general_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.money_get"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2.quest_data
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "rewards_info"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "complete"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L8_2 = 0
  L9_2 = 6
  L10_2 = L3_2.title
  L5_2.caption = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = 0
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.position = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = L5_2.textSize
  L12_2 = L12_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.size = L10_2
  L10_2 = L8_2 + L9_2
  L11_2 = L5_2.height
  L8_2 = L10_2 + L11_2
  L10_2 = L3_2.description
  if L10_2 then
    L6_2.visible = true
    L10_2 = {}
    L12_2 = L6_2
    L11_2 = L6_2.findWidget
    L13_2 = "description"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L3_2.description
    L11_2.caption = L12_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L10_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L13_2 = L6_2
    L12_2 = L6_2.findWidget
    L14_2 = "cards_icon"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L6_2
    L13_2 = L6_2.findWidget
    L15_2 = "cards_amount"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L3_2.cards_image
    L12_2.image = L14_2
    L14_2 = L3_2.cards_amount
    L13_2.caption = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L10_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L10_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L15_2 = L6_2
    L14_2 = L6_2.findWidget
    L16_2 = "scores_icon"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L6_2
    L15_2 = L6_2.findWidget
    L17_2 = "scores_amount"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L3_2.scores_image
    L14_2.image = L16_2
    L16_2 = L3_2.scores_amount
    L15_2.caption = L16_2
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = 0
    L18_2 = L8_2
    L16_2 = L16_2(L17_2, L18_2)
    L6_2.position = L16_2
    L16_2 = MyGUI
    L16_2 = L16_2.IntSize
    L17_2 = 180
    L18_2 = 20
    L16_2 = L16_2(L17_2, L18_2)
    L6_2.size = L16_2
    L16_2 = L8_2 + L9_2
    L8_2 = L16_2 + 20
    L16_2 = L3_1.center_widgets_in_container_h
    L17_2 = L6_2
    L18_2 = L10_2
    L19_2 = 2
    L16_2(L17_2, L18_2, L19_2)
  else
    L6_2.visible = false
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 0
    L12_2 = 0
    L10_2 = L10_2(L11_2, L12_2)
    L6_2.size = L10_2
  end
  L10_2 = L3_2.complete
  if L10_2 then
    L7_2.visible = true
    L10_2 = L3_2.complete
    L7_2.caption = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 0
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.position = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 180
    L12_2 = L7_2.textSize
    L12_2 = L12_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.size = L10_2
    L10_2 = L8_2 + L9_2
    L11_2 = L7_2.height
    L8_2 = L10_2 + L11_2
  else
    L7_2.visible = false
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 0
    L12_2 = 0
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.size = L10_2
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = 12
  L12_2 = 12
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.position = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.size = L10_2
  L10_2 = A0_2.widget
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L4_2.width
  L12_2 = L12_2 + 18
  L13_2 = L4_2.height
  L13_2 = L13_2 + 21
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.size = L11_2
  L10_2 = L8_1.baseclass
  L10_2 = L10_2._setup
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
end

L8_1._setup = L9_1
L9_1 = L0_1.class
L10_1 = L6_1
L9_1 = L9_1(L10_1)
L9_1.name = "depths_chaos_quests_modal"
L9_1.parent_visible = true

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = require
  L4_2 = "window.actions.depths_chaos.tab_quests"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.quests = L3_2
  L3_2 = require
  L4_2 = "window.actions.depths_chaos.tab_rewards"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.rewards = L3_2
  A0_2.tabs = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "quests"
  end
  A0_2.page_to_activate = L2_2
  L2_2 = A0_2.tabs
  L3_2 = A0_2.page_to_activate
  L2_2 = L2_2[L3_2]
  A0_2.active_tab = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._action = nil
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = A0_2._season_id
    if L3_2 then
      L3_2 = A0_2._season_id
      L4_2 = L2_2.current_season
      L4_2 = L4_2.id
      if L3_2 ~= L4_2 then
        goto lbl_27
      end
    end
    A0_2._action = L2_2
    L3_2 = L2_2.current_season
    L3_2 = L3_2.id
    A0_2._season_id = L3_2
  end
  ::lbl_27::
end

L9_1.fill_action = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_action
  L1_2(L2_2)
  L1_2 = A0_2._action
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  A0_2.need_close = true
  L1_2 = A0_2._lock_close
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
  L1_2 = false
  return L1_2
end

L9_1.check_active = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.process_events = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_title"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "goto_quests"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["depths_chaos_quests.quests_tab"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_current_progress
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_counter"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.int_to_string
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = " "
  L5_2 = TRSTR
  L5_2 = L5_2.icon_depths_chaos_quests_score
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.update_notifications
  L2_2(L3_2)
end

L9_1.update_content = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos_quests.scores_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_progress_panel_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L9_1.update_dots = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_quests_trophy_road
  return L1_2
end

L9_1.get_model = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.quest_popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/guild/festive_event/quest_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.quest_popup = L3_2
  end
  L3_2 = A0_2.quest_popup
  L3_2.quest_data = A2_2
  L3_2 = A0_2.quest_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_quest_popup = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.SetSize
  L7_2 = 18
  L8_2 = 18
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "scores_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.drop_progress
  L8_2 = L5_2
  L9_2 = A1_2
  L10_2 = L4_2
  L11_2 = A3_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L9_1.show_progress_drop = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2
  L3_2 = A2_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cards_icon"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L5_1.current_scene
    if L4_2 then
      goto lbl_13
    end
  end
  do return end
  ::lbl_13::
  L4_2 = L5_1.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.drop_resource
  L6_2 = {}
  L6_2.resource = "depths_chaos_souls"
  L7_2 = L3_1.absolute_center
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L6_2.start_pos = L7_2
  L6_2.count = A1_2
  L4_2(L5_2, L6_2)
end

L9_1.show_souls_drop = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  if not L5_2 or not A4_2 then
    return
  end
  L6_2 = {}
  L7_2 = A4_2.absoluteLeft
  L8_2 = A4_2.width
  L8_2 = L8_2 * 0.5
  L7_2 = L7_2 + L8_2
  L8_2 = A4_2.absoluteTop
  L9_2 = A4_2.height
  L9_2 = L9_2 * 0.5
  L8_2 = L8_2 + L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = L3_1.absolute_center
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = L7_1.create_fireworks
  L9_2 = {}
  L10_2 = {}
  L11_2 = L7_2[1]
  L12_2 = L7_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.start_pos = L10_2
  L9_2.end_pos = L6_2
  L9_2.icon = A3_2
  L9_2.modal = A0_2
  L9_2.count = A2_2
  L9_2.skip_sound = true
  
  function L10_2()
    local L0_3, L1_3
  end
  
  L9_2.on_end = L10_2
  L9_2.popup_colour = "#ca4afa"
  L8_2(L9_2)
end

L9_1.drop_progress = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.quest_popup
  if L1_2 then
    L1_2 = A0_2.quest_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.page_container
  A1_2.container = L2_2
  L2_2 = A0_2.thread
  A1_2.thread = L2_2
  A0_2.active_tab = A1_2
  L2_2 = true
  return L2_2
end

L9_1.on_tab_change = L10_1
return L9_1
