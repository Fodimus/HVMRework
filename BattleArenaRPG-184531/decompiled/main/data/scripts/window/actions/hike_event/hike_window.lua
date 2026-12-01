local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.drop"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.actions.hike_event.select_heroes_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.resource_drop_label"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.actions"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "hike_task_modal"
L15_1.parent_visible = true
L16_1 = require
L17_1 = "window.actions.hike_event.task_heroes_slot"
L16_1 = L16_1(L17_1)
L15_1.slot_class = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L15_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/actions/hike_event/task_window.layout"
  A0_2._task = A1_2
  L4_2 = A0_2._task
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  A0_2._task_def = L4_2
  A0_2._state = nil
  A0_2._timer = 0
  A0_2._action_end_at = A2_2
  A0_2._window = A3_2
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hike_assignments
  return L1_2
end

L15_1.get_model = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._action_end_at
  L3_2 = L3_2 - L2_2
  if L3_2 < 0 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._league = L3_2
  L3_2 = L7_1
  L4_2 = A0_2.root
  L5_2 = "hike_event"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L3_2 = A0_2.resource_label
  if not L3_2 then
    L3_2 = L13_1
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "resource_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.resource_label = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_state
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "hike_assignments.task_"
  L6_2 = A0_2._task_def
  L6_2 = L6_2.complexity
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_info
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_rewards
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_rewards
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_defenders
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_defenders
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_bnt
  L3_2(L4_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._task
  L3_2 = L2_2
  L2_2 = L2_2.get_state
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.assignments_state
  L3_2 = L3_2._tostring
  L3_2 = L3_2[L2_2]
  A0_2._state = L3_2
  L3_2 = A0_2._task
  L4_2 = L3_2
  L3_2 = L3_2.get_update_state_time
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._next_update = L3_2
end

L15_1.update_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._window
  L2_2 = L1_2
  L1_2 = L1_2.on_screen_resize
  L1_2(L2_2)
end

L15_1.on_screen_resize = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "hike_event"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "info_cont"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "info_block"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "time_block"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._state
  if L7_2 ~= "accepted" then
    L7_2 = A0_2._state
    if L7_2 ~= "completed" then
      goto lbl_29
    end
  end
  L6_2.visible = true
  L5_2.visible = false
  goto lbl_31
  ::lbl_29::
  L6_2.visible = false
  L5_2.visible = true
  ::lbl_31::
  L7_2 = "#5cc6ff"
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "cost"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["hike_assignment.requests.cost"]
  L12_2 = L7_2
  L13_2 = L6_1.hike_event_settings
  L13_2 = L13_2.assignments_start_cost
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.value = L12_2
  L12_2 = TRSTR
  L13_2 = "icon_hike_tickets_"
  L14_2 = L3_2.def
  L14_2 = L14_2.reskin
  L13_2 = L13_2 .. L14_2
  L12_2 = L12_2[L13_2]
  L10_2.icon = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = L2_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L9_2 = L9_2.hike_event
  L10_2 = A0_2._task
  L11_2 = L10_2
  L10_2 = L10_2.get_start_time
  L10_2 = L10_2(L11_2)
  L12_2 = L9_2
  L11_2 = L9_2.has_advance_donate_pass
  L13_2 = A0_2._state
  L13_2 = L10_2 or L13_2
  if L13_2 ~= "accepted" or not L10_2 then
    L13_2 = L2_2
  end
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L5_2
  L12_2 = L5_2.findWidget
  L14_2 = "need_time"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2._task_def
  L13_2 = L13_2.complexity
  L14_2 = L6_1.hikes_task_complexity
  L14_2 = L14_2.by_id
  L14_2 = L14_2[L13_2]
  L15_2 = L14_2.time
  if L11_2 then
    L15_2 = L15_2 / 2
    L7_2 = "#00ff00"
  end
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["assignment.requests.time"]
  L19_2 = L7_2
  L20_2 = L12_1.timediff_tostring
  L21_2 = L15_2
  L22_2 = true
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = "#ffffff"
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2.time = L19_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L12_2.caption = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.update_task_timer
  L16_2(L17_2)
end

L15_1.setup_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_cont"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "time_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._state
  if L2_2 ~= "accepted" then
    L2_2 = A0_2._state
    if L2_2 ~= "completed" then
      goto lbl_52
    end
  end
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "progress"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "progress_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._task_def
  L4_2 = L4_2.complexity
  L5_2 = L6_1.hikes_task_complexity
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._task_def
  L7_2 = L7_2.finish_at
  L7_2 = L7_2 - L6_2
  if L7_2 < 0 then
    L7_2 = 0
  end
  L8_2 = A0_2._task
  L9_2 = L8_2
  L8_2 = L8_2.get_start_time
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2._task_def
  L9_2 = L9_2.finish_at
  L9_2 = L9_2 - L8_2
  L10_2 = L5_2.time
  L11_2 = L5_2.time
  if L9_2 < L11_2 then
    L10_2 = L10_2 / 2
  end
  L2_2.progressRange = L10_2
  L2_2.progressPosition = L7_2
  L11_2 = L12_1.timediff_tostring
  L12_2 = L7_2
  L11_2 = L11_2(L12_2)
  L3_2.caption = L11_2
  goto lbl_53
  ::lbl_52::
  L1_2.visible = false
  ::lbl_53::
end

L15_1.update_task_timer = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._next_update
  if L2_2 then
    L2_2 = A0_2._next_update
    L2_2 = L2_2 - A1_2
    if L2_2 < 0 then
      L2_2 = 0
      L4_2 = A0_2
      L3_2 = A0_2.update_state
      L3_2(L4_2)
      L3_2 = A0_2._state
      if L3_2 == "completed" then
        L4_2 = A0_2
        L3_2 = A0_2.update_bnt
        L3_2(L4_2)
        L4_2 = A0_2
        L3_2 = A0_2.take_rewards
        L5_2 = nil
        L3_2(L4_2, L5_2)
      end
    end
    L3_2 = A0_2._state
    if L3_2 == "accepted" then
      L4_2 = A0_2
      L3_2 = A0_2.update_task_timer
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.update_speed_bnt
      L3_2(L4_2)
    end
  end
end

L15_1.update_timer = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = {}
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._task
  L5_2 = L4_2
  L4_2 = L4_2.get_start_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.have_pass
  L8_2 = A0_2._state
  L8_2 = L4_2 or L8_2
  if L8_2 ~= "accepted" or not L4_2 then
    L8_2 = L3_2
  end
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_1.hike_event_settings
    L7_2 = L7_2.pass_mult
    if L7_2 then
      goto lbl_25
    end
  end
  L7_2 = 1
  ::lbl_25::
  L9_2 = L5_2
  L8_2 = L5_2.have_pass
  L10_2 = L3_2
  L11_2 = L6_1.hike_event_settings
  L11_2 = L11_2.advanced_pass_donate_id
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L8_2 = L6_1.hike_event_settings
    L7_2 = L8_2.advanced_mult
  end
  L8_2 = A0_2._task
  L9_2 = L8_2
  L8_2 = L8_2.check_heroes_tag
  L10_2 = A0_2._task
  L11_2 = L10_2
  L10_2 = L10_2.dump_defenders
  L10_2 = L10_2(L11_2)
  L11_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L9_2 = L6_1.hike_event_settings
    L9_2 = L9_2.tag_mult
    if L9_2 then
      goto lbl_48
    end
  end
  L9_2 = 0
  ::lbl_48::
  L10_2 = L2_2.model
  L10_2 = L10_2.actions
  L11_2 = L10_2
  L10_2 = L10_2.get
  L12_2 = "festive_event"
  L13_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = A0_2._state
  if L11_2 ~= "completed" then
    L11_2 = A0_2._state
    if L11_2 == "rewarded" then
    else
      L11_2 = ipairs
      L12_2 = A0_2._task_def
      L12_2 = L12_2.reward
      L12_2 = L12_2.drop_def
      L12_2 = L12_2.drop
      L12_2 = L12_2.by_drop_id_sorted
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L9_1.drop_type_to_reward_type
        L17_2 = L15_2.drop_type
        L16_2 = L16_2(L17_2)
        L17_2 = L15_2.count
        L18_2 = true
        L19_2 = L4_1.reward_type
        L19_2 = L19_2.hike_points
        if L16_2 == L19_2 then
          if L6_2 then
            L17_2 = L7_2 * L17_2
          end
          if L8_2 then
            L19_2 = table
            L19_2 = L19_2.insert
            L20_2 = L1_2
            L21_2 = {}
            L21_2.type = L16_2
            L22_2 = L15_2.drop_type
            L21_2.drop_type = L22_2
            L22_2 = math
            L22_2 = L22_2.ceil
            L23_2 = L9_2 / 100
            L23_2 = L17_2 * L23_2
            L22_2 = L22_2(L23_2)
            L21_2.amount = L22_2
            L22_2 = L15_2.quality
            L21_2.quality = L22_2
            L21_2.pass = false
            L21_2.tag = true
            L19_2(L20_2, L21_2)
          end
        else
          L19_2 = L4_1.reward_type
          L19_2 = L19_2.festive_item
          if L16_2 == L19_2 then
            if L10_2 then
              L19_2 = L10_2.active
              if L19_2 then
                L19_2 = A0_2._task
                L19_2 = L19_2.complexity
                L20_2 = L4_1.assignments_complexity
                L20_2 = L20_2.easy
                if L19_2 ~= L20_2 then
                  goto lbl_118
                end
              end
            end
            L18_2 = false
          end
        end
        ::lbl_118::
        if L18_2 then
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L1_2
          L21_2 = {}
          L21_2.type = L16_2
          L22_2 = L15_2.drop_type
          L21_2.drop_type = L22_2
          L21_2.amount = L17_2
          L22_2 = L15_2.quality
          L21_2.quality = L22_2
          L21_2.pass = L6_2
          L19_2(L20_2, L21_2)
        end
      end
      L11_2 = A0_2._task
      L11_2 = L11_2.complexity
      L12_2 = L4_1.assignments_complexity
      L12_2 = L12_2.easy
      if L11_2 == L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2
        L13_2 = {}
        L14_2 = L4_1.reward_type
        L14_2 = L14_2.festive_item
        L13_2.type = L14_2
        L13_2.amount = "0-1"
        L11_2(L12_2, L13_2)
      end
    end
  end
  A0_2.rewards_list = L1_2
end

L15_1.fill_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_cont"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hike_event
  L7_2 = L5_2
  L6_2 = L5_2.get_last_active_def
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = 0
  L9_2 = 6
  L10_2 = L3_2.model
  L10_2 = L10_2.actions
  L10_2 = L10_2.festive_event
  L11_2 = L10_2
  L10_2 = L10_2.get_last_active_def
  L10_2 = L10_2(L11_2)
  if not L10_2 then
    L10_2 = {}
  end
  L11_2 = L10_2.reskin
  if not L11_2 then
    L11_2 = "halloween"
  end
  L12_2 = ipairs
  L13_2 = A0_2.rewards_list
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = L2_2
    L17_2 = L2_2.createWidget
    L19_2 = "ItemWidget"
    L20_2 = "nx_item_51x46"
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = 0
    L23_2 = 0
    L24_2 = 51
    L25_2 = 46
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = ""
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L17_2.frame_color = "#969696"
    L17_2.inheritsPick = false
    L18_2 = ""
    L19_2 = {}
    L19_2.color = "#ffffff"
    L20_2 = L16_2.type
    L21_2 = L4_1.reward_type
    L21_2 = L21_2.festive_item
    if L20_2 == L21_2 then
      L20_2 = application
      L20_2 = L20_2.resources
      L21_2 = L20_2
      L20_2 = L20_2.GetDelayedImage
      L22_2 = "gamedata/art/festive_event/"
      L23_2 = L11_2
      L24_2 = "/festive_item_rnd.nxi"
      L22_2 = L22_2 .. L23_2 .. L24_2
      L20_2 = L20_2(L21_2, L22_2)
      L17_2.image = L20_2
      L21_2 = L17_2
      L20_2 = L17_2.findSkinWidget
      L22_2 = "x_value"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = "x"
      L22_2 = L16_2.amount
      L21_2 = L21_2 .. L22_2
      L20_2.caption = L21_2
      L21_2 = TRSTR
      L22_2 = "festive_element."
      L23_2 = L11_2
      L22_2 = L22_2 .. L23_2
      L21_2 = L21_2[L22_2]
      L19_2.title = L21_2
      L21_2 = L0_1.format
      L22_2 = TRSTR
      L22_2 = L22_2["hike_event.hike_window_reward_festive_item"]
      L23_2 = {}
      L24_2 = TRSTR
      L25_2 = "festive_event."
      L26_2 = L11_2
      L25_2 = L25_2 .. L26_2
      L24_2 = L24_2[L25_2]
      L23_2.name = L24_2
      L21_2 = L21_2(L22_2, L23_2)
      L19_2.status = L21_2
    else
      L20_2 = ""
      L21_2 = L16_2.pass
      if L21_2 then
        L20_2 = "#00ff00"
      end
      L21_2 = application
      L21_2 = L21_2.resources
      L22_2 = L21_2
      L21_2 = L21_2.GetDelayedImage
      L23_2 = "gamedata/art/hike_event/"
      L24_2 = L6_2.reskin
      L25_2 = "/item_hike_points.nxi"
      L23_2 = L23_2 .. L24_2 .. L25_2
      L21_2 = L21_2(L22_2, L23_2)
      L17_2.image = L21_2
      L22_2 = L17_2
      L21_2 = L17_2.findSkinWidget
      L23_2 = "x_value"
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = L20_2
      L23_2 = "x"
      L24_2 = L16_2.amount
      L22_2 = L22_2 .. L23_2 .. L24_2
      L21_2.caption = L22_2
      L22_2 = L16_2.tag
      if L22_2 then
        L23_2 = L17_2
        L22_2 = L17_2.createWidgetS
        L24_2 = MyGUI
        L24_2 = L24_2.WidgetStyle
        L24_2 = L24_2.Overlapped
        L25_2 = "TextBox"
        L26_2 = "ng_label_autosize"
        L27_2 = MyGUI
        L27_2 = L27_2.IntCoord
        L28_2 = 40
        L29_2 = 0
        L30_2 = 18
        L31_2 = 18
        L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
        L28_2 = MyGUI
        L28_2 = L28_2.Align
        L28_2 = L28_2()
        L29_2 = ""
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        L23_2 = TRSTR
        L24_2 = "icon_"
        L25_2 = L4_1.valid_battle_tags
        L26_2 = A0_2._task
        L26_2 = L26_2.tag
        L25_2 = L25_2[L26_2]
        L24_2 = L24_2 .. L25_2
        L23_2 = L23_2[L24_2]
        L22_2.caption = L23_2
        L23_2 = TRSTR
        L23_2 = L23_2["hike_event.hike_window_reward_tag"]
        L19_2.status = L23_2
      end
      L22_2 = TRSTR
      L22_2 = L22_2.hike_points
      L19_2.title = L22_2
    end
    L21_2 = L17_2
    L20_2 = L17_2.eventMouseButtonPressed
    
    function L22_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2.reward_popup
      L2_3 = L1_3
      L1_3 = L1_3.update_info
      L3_3 = L19_2
      L1_3(L2_3, L3_3)
      L1_3 = A0_2.reward_popup
      L1_3 = L1_3.root
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L20_2(L21_2, L22_2)
    if L17_2 then
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = L7_2
      L22_2 = L17_2
      L20_2(L21_2, L22_2)
      L20_2 = L17_2.width
      L8_2 = L8_2 + L20_2
    end
  end
  L12_2 = next
  L13_2 = L7_2
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L2_2.width
    L13_2 = L13_2 - L8_2
    L14_2 = #L7_2
    L14_2 = L14_2 - 1
    L14_2 = L9_2 * L14_2
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 / 2
    L12_2 = L12_2(L13_2)
    L13_2 = L12_2
    L14_2 = ipairs
    L15_2 = L7_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = L13_2
      L21_2 = L18_2.top
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L19_2 = L18_2.width
      L19_2 = L13_2 + L19_2
      L13_2 = L19_2 + L9_2
    end
  end
end

L15_1.create_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.reward_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = {}
  L5_2.color = "#ffffff"
  L5_2.title = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.reward_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L15_1.show_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "defenders"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.slot_class
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.load_layout
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  A0_2.defenders_slot = L2_2
end

L15_1.create_defenders = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._task_def
  L1_2 = L1_2.defenders
  L2_2 = A0_2.defenders_slot
  L3_2 = L2_2
  L2_2 = L2_2.fill
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L15_1.update_defenders = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.update_bnt
  L2_2(L3_2)
  L2_2 = A1_2.stateSelected
  if L2_2 then
    A1_2.enabled = false
    L2_2 = L10_1
    L3_2 = A0_2._task_def
    L4_2 = A0_2._task
    L5_2 = A0_2._action_end_at
    L6_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = L2_2.accepted
      if L0_3 then
        L0_3 = L5_1.hike_accepte_task
        L1_3 = {}
        L2_3 = A0_2._task_def
        L2_3 = L2_3.task_id
        L1_3.task_id = L2_3
        L2_3 = L2_2
        L3_3 = L2_3
        L2_3 = L2_3.get_defenders
        L2_3 = L2_3(L3_3)
        L1_3.heroes = L2_3
        L0_3 = L0_3(L1_3)
        L1_3 = L11_1
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["tournament_canceled.applying_command"]
        L2_3.text = L3_3
        L1_3 = L1_3(L2_3)
        L2_3 = L2_1.instance
        L3_3 = L2_3
        L2_3 = L2_3.exec_sync_command
        L4_3 = L0_3
        L2_3(L3_3, L4_3)
        L3_3 = L1_3
        L2_3 = L1_3.close
        L2_3(L3_3)
        L2_3 = L2_1.instance
        L4_3 = L2_3
        L3_3 = L2_3.server_time
        L3_3 = L3_3(L4_3)
        L4_3 = L2_1.instance
        L4_3 = L4_3.model
        L4_3 = L4_3.user
        L5_3 = L4_3
        L4_3 = L4_3.get_hike_tickets
        L6_3 = L3_3
        L4_3 = L4_3(L5_3, L6_3)
        if not L4_3 then
          L4_3 = 0
        end
        L5_3 = {}
        L6_3 = "hike_mission"
        L7_3 = A0_2._task_def
        L7_3 = L7_3.complexity
        L5_3.k1 = L7_3
        L7_3 = A0_2._task_def
        L7_3 = L7_3.task_id
        L5_3.k2 = L7_3
        L7_3 = A0_2._task_def
        L7_3 = L7_3.is_donate
        if L7_3 then
          L7_3 = 1
          if L7_3 then
            goto lbl_57
          end
        end
        L7_3 = 0
        ::lbl_57::
        L5_3.k3 = L7_3
        L5_3[1] = L6_3
        L6_3 = application
        L6_3 = L6_3.stat
        L7_3 = L6_3
        L6_3 = L6_3.spent
        L8_3 = {}
        L8_3.currency = "hike_tickets"
        L9_3 = L6_1.hike_event_settings
        L9_3 = L9_3.assignments_start_cost
        L8_3.amount = L9_3
        L8_3.mechanics = L5_3
        L8_3.value = L4_3
        L6_3(L7_3, L8_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.update_task
        L6_3(L7_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.setup_info
        L6_3(L7_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.update_defenders
        L6_3(L7_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.fill_rewards
        L8_3 = true
        L6_3(L7_3, L8_3)
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.create_rewards
        L6_3(L7_3)
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_bnt
      L0_3(L1_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L2_2 = L14_1.add_hike_tickets
    L3_2 = {}
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_bnt
      L0_3(L1_3)
    end
    
    L3_2.wait_callback = L4_2
    L2_2(L3_2)
  end
end

L15_1.on_setup_defenders_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_timer
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._timer
    L3_2 = L3_2 + 1
    A0_2._timer = L3_2
    L3_2 = A0_2._action_end_at
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      A0_2._need_close = true
    end
    L4_2 = A0_2.resource_label
    if L4_2 then
      L4_2 = A0_2.resource_label
      L5_2 = L4_2
      L4_2 = L4_2.update_value
      L4_2(L5_2)
    end
  end
  L2_2 = A0_2._state
  if L2_2 ~= "rotten" then
    L2_2 = A0_2._state
    if L2_2 ~= "none" then
      L2_2 = A0_2._need_close
      if not L2_2 then
        goto lbl_46
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  ::lbl_46::
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._task
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  A0_2._task_def = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L15_1.update_task = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.have_pass
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "info_cont"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "speed"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "pass_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L3_2
  L6_2.visible = L7_2
  L5_2.stateSelected = L3_2
  L8_2 = A0_2
  L7_2 = A0_2.calc_speed_price
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L1_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gems
  if L7_2 > L8_2 then
    L9_2 = L3_1.colors
    L9_2 = L9_2.insufficient
    if L9_2 then
      goto lbl_38
    end
  end
  L9_2 = ""
  ::lbl_38::
  if 0 < L7_2 then
    L5_2.visible = true
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["assignments.take_speedup"]
    L13_2 = L9_2
    L14_2 = L8_1.int_to_string
    L15_2 = L7_2
    L14_2 = L14_2(L15_2)
    L15_2 = "#ffffff"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2.price = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L5_2.caption = L10_2
  else
    L5_2.visible = false
  end
  L10_2 = L6_2.object
  if not L10_2 then
    L10_2 = Sandbox
    L10_2 = L10_2.Container
    L10_2 = L10_2()
    L11_2 = images
    L11_2 = L11_2.icons
    L11_2 = L11_2.hike_pass
    L12_2 = L0_1.new
    L13_2 = {}
    L14_2 = Sandbox
    L14_2 = L14_2.SpriteBox
    L14_2 = L14_2()
    L13_2.Image = L11_2
    L15_2 = {}
    L16_2 = 0
    L17_2 = -7
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L13_2.Pos = L15_2
    L15_2 = {}
    L16_2 = L6_2.width
    L17_2 = L6_2.height
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L13_2.Size = L15_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L14_2 = L10_2
    L13_2 = L10_2.AddObject
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L6_2.object = L10_2
  end
end

L15_1.update_speed_bnt = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "setup"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._state
  L3_2 = L3_2 == "generated"
  L2_2.enabled = L3_2
  L3_2 = L6_1.hike_event_settings
  L3_2 = L3_2.assignments_start_cost
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_hike_tickets
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2 <= L4_2
  L2_2.stateSelected = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_speed_bnt
  L5_2(L6_2)
end

L15_1.update_bnt = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._state
  if L1_2 ~= "accepted" then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._task
  L3_2 = L2_2
  L2_2 = L2_2.calc_speed_price
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L15_1.calc_speed_price = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L5_1.hike_assignments_take_task_reward
  L3_2 = {}
  L4_2 = A0_2._task_def
  L4_2 = L4_2.task_id
  L3_2.task_id = L4_2
  L3_2.paid = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_state
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_bnt
  L4_2(L5_2)
  L4_2 = L2_2.spent_gems
  if L4_2 then
    L4_2 = {}
    L5_2 = "hike_speed_up"
    L6_2 = A0_2._task_def
    L6_2 = L6_2.complexity
    L4_2.k1 = L6_2
    L6_2 = A0_2._task_def
    L6_2 = L6_2.task_id
    L4_2.k2 = L6_2
    L6_2 = A0_2._task_def
    L6_2 = L6_2.is_donate
    if L6_2 then
      L6_2 = 1
      if L6_2 then
        goto lbl_35
      end
    end
    L6_2 = 0
    ::lbl_35::
    L4_2.k3 = L6_2
    L4_2[1] = L5_2
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.spent
    L7_2 = {}
    L7_2.currency = "gems"
    L8_2 = L2_2.spent_gems
    L7_2.amount = L8_2
    L7_2.mechanics = L4_2
    L8_2 = L2_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.gems
    L7_2.value = L8_2
    L5_2(L6_2, L7_2)
  end
  if L3_2 then
    L4_2 = {}
    L5_2 = L2_2.rewards
    L4_2.rewards = L5_2
    L4_2.drop = L3_2
    A0_2._rewarded = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L15_1.take_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_state
  L3_2(L4_2)
  L3_2 = A1_2.stateSelected
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["hike_assignment.pass.speed.required"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2._state
  if L3_2 == "accepted" then
    L3_2 = A0_2._task
    L4_2 = L3_2
    L3_2 = L3_2.calc_speed_price
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.resources
    L4_2 = L4_2.gems
    if L3_2 <= L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.take_rewards
      L7_2 = true
      L5_2(L6_2, L7_2)
    else
      L5_2 = L14_1.need_more_gems
      L6_2 = {}
      L6_2.cost = L3_2
      
      function L7_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_bnt
        L2_3 = A1_2
        L0_3(L1_3, L2_3)
      end
      
      L6_2.wait_callback = L7_2
      L5_2(L6_2)
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.update_bnt
    L3_2(L4_2)
  end
end

L15_1.on_speed_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.add_hike_tickets
  L3_2 = {}
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_bnt
    L0_3(L1_3)
  end
  
  L3_2.wait_callback = L4_2
  L2_2(L3_2)
end

L15_1.on_add_currency_MouseButtonClick = L16_1
return L15_1
