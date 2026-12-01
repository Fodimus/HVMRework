local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.drop"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.pets.select_heroes_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.time"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.resource_drop_label"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.actions"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "pets_task_modal"
L17_1 = require
L18_1 = "window.pets.task_heroes_slot"
L17_1 = L17_1(L18_1)
L16_1.slot_class = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/pets/task_window.layout"
  A0_2._task = A1_2
  L2_2 = A0_2._task
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  A0_2._task_def = L2_2
  A0_2._state = nil
  A0_2._timer = 0
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.assignments
  return L1_2
end

L16_1.get_model = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._league = L3_2
  L3_2 = L7_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/baloon_title.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.item_popup = L3_2
  L3_2 = A0_2.resource_label
  if not L3_2 then
    L3_2 = L14_1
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
  L5_2 = "assignments.task_"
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

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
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

L16_1.update_state = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_cont"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "info_block"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "time_block"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._state
  if L4_2 ~= "accepted" then
    L4_2 = A0_2._state
    if L4_2 ~= "completed" then
      goto lbl_20
    end
  end
  L3_2.visible = true
  L2_2.visible = false
  goto lbl_22
  ::lbl_20::
  L3_2.visible = false
  L2_2.visible = true
  ::lbl_22::
  L4_2 = "#5cc6ff"
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "cost"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["assignment.requests.cost"]
  L9_2 = L4_2
  L10_2 = L6_1.pets_settings
  L10_2 = L10_2.assignments_start_cost
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.value = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "need_time"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._task_def
  L7_2 = L7_2.complexity
  L8_2 = L6_1.assignments_task_complexity
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["assignment.requests.time"]
  L12_2 = L4_2
  L13_2 = L13_1.timediff_tostring
  L14_2 = L8_2.time
  L15_2 = true
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.time = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L6_2.caption = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.update_task_timer
  L9_2(L10_2)
end

L16_1.setup_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      goto lbl_42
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
  L5_2 = L6_1.assignments_task_complexity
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
  L8_2 = L5_2.time
  L2_2.progressRange = L8_2
  L2_2.progressPosition = L7_2
  L8_2 = L13_1.timediff_tostring
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L3_2.caption = L8_2
  goto lbl_43
  ::lbl_42::
  L1_2.visible = false
  ::lbl_43::
end

L16_1.update_task_timer = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._next_update
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._next_update
    L2_2 = L2_2 - L1_2
    if L2_2 < 0 then
      L2_2 = 0
      L4_2 = A0_2
      L3_2 = A0_2.update_state
      L3_2(L4_2)
      L3_2 = A0_2._state
      if L3_2 == "completed" then
        L4_2 = A0_2
        L3_2 = A0_2.fill_rewards
        L3_2(L4_2)
        L4_2 = A0_2
        L3_2 = A0_2.create_rewards
        L3_2(L4_2)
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

L16_1.update_timer = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L6_2 = L5_2
  L5_2 = L5_2.have_pass
  L7_2 = A0_2._state
  L7_2 = L4_2 or L7_2
  if L7_2 ~= "accepted" or not L4_2 then
    L7_2 = L3_2
  end
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._state
  if L6_2 ~= "completed" then
    L6_2 = A0_2._state
    if L6_2 ~= "rewarded" then
      goto lbl_37
    end
  end
  L6_2 = A0_2._task
  L7_2 = L6_2
  L6_2 = L6_2.get_rewards
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L1_2 = L6_2
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.pass = L5_2
  end
  goto lbl_88
  ::lbl_37::
  L6_2 = A0_2._task_def
  L6_2 = L6_2.pet_coins
  if L6_2 then
    L6_2 = A0_2._task_def
    L6_2 = L6_2.pet_coins
    if 0 < L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L8_2 = {}
      L9_2 = L4_1.reward_type
      L9_2 = L9_2.pet_coins
      L8_2.type = L9_2
      L8_2.amount = 1
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = ipairs
  L7_2 = A0_2._task_def
  L7_2 = L7_2.reward
  L7_2 = L7_2.drop_def
  L7_2 = L7_2.drop
  L7_2 = L7_2.by_drop_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_1.drop_type_to_reward_type
    L12_2 = L10_2.drop_type
    L11_2 = L11_2(L12_2)
    L12_2 = L10_2.count
    if L5_2 then
      L13_2 = L10_2.drop_type
      L14_2 = L4_1.drop_type
      L14_2 = L14_2.pet_fragments
      if L13_2 == L14_2 then
        L12_2 = 2 * L12_2
      end
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L1_2
    L15_2 = {}
    L15_2.type = L11_2
    L16_2 = L10_2.drop_type
    L15_2.drop_type = L16_2
    L15_2.amount = L12_2
    L16_2 = L10_2.quality
    L15_2.quality = L16_2
    L15_2.pass = L5_2
    L13_2(L14_2, L15_2)
  end
  ::lbl_88::
  A0_2.rewards_list = L1_2
end

L16_1.fill_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L3_2 = {}
  L3_2.skin = "nx_item_51x46"
  L4_2 = A0_2.item_popup
  L3_2.popup = L4_2
  L3_2.scale = 1.8
  L3_2.x = 0
  L3_2.y = 0
  L4_2 = A0_2._state
  L4_2 = L4_2 == "rewarded"
  L3_2.disabled = L4_2
  L4_2 = {}
  L5_2 = 0
  L6_2 = 6
  L7_2 = ipairs
  L8_2 = A0_2.rewards_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L8_1.fill_assignments_reward
    L13_2 = L2_2
    L14_2 = L11_2
    L15_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = L12_2.width
      L5_2 = L5_2 + L13_2
    end
  end
  L7_2 = next
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = math
    L7_2 = L7_2.ceil
    L8_2 = L2_2.width
    L8_2 = L8_2 - L5_2
    L9_2 = #L4_2
    L9_2 = L9_2 - 1
    L9_2 = L6_2 * L9_2
    L8_2 = L8_2 - L9_2
    L8_2 = L8_2 / 2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = ipairs
    L10_2 = L4_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = L8_2
      L16_2 = L13_2.top
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.position = L14_2
      L14_2 = L13_2.width
      L14_2 = L8_2 + L14_2
      L8_2 = L14_2 + L6_2
    end
  end
end

L16_1.create_rewards = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_popup = L17_1

function L17_1(A0_2)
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

L16_1.create_defenders = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._task_def
  L1_2 = L1_2.defenders
  L2_2 = A0_2.defenders_slot
  L3_2 = L2_2
  L2_2 = L2_2.fill
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L16_1.update_defenders = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.update_bnt
  L2_2(L3_2)
  L2_2 = A1_2.stateSelected
  if L2_2 then
    A1_2.enabled = false
    L2_2 = L11_1
    L3_2 = A0_2._task_def
    L4_2 = A0_2._task
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L2_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = L2_2.accepted
      if L0_3 then
        L0_3 = L5_1.assignments_accepte_task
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
        L1_3 = L12_1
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
        L3_3 = L2_3
        L2_3 = L2_3.server_time
        L2_3 = L2_3(L3_3)
        L3_3 = L2_1.instance
        L3_3 = L3_3.model
        L3_3 = L3_3.user
        L4_3 = L3_3
        L3_3 = L3_3.get_assignments_keys
        L5_3 = L2_3
        L3_3 = L3_3(L4_3, L5_3)
        if not L3_3 then
          L3_3 = 0
        end
        L4_3 = {}
        L5_3 = "pet"
        L6_3 = tostring
        L7_3 = A0_2._task_def
        L7_3 = L7_3.complexity
        L6_3 = L6_3(L7_3)
        L4_3.k1 = L6_3
        L6_3 = tonumber
        L7_3 = L3_3
        L6_3 = L6_3(L7_3)
        L4_3.value = L6_3
        L4_3[1] = L5_3
        L5_3 = application
        L5_3 = L5_3.stat
        L6_3 = L5_3
        L5_3 = L5_3.spent
        L7_3 = {}
        L7_3.currency = "assignments_keys"
        L8_3 = L6_1.pets_settings
        L8_3 = L8_3.assignments_start_cost
        L7_3.amount = L8_3
        L7_3.mechanics = L4_3
        L8_3 = L2_1.instance
        L8_3 = L8_3.model
        L8_3 = L8_3.user
        L8_3 = L8_3.resources
        L8_3 = L8_3.assignments_keys
        L7_3.value = L8_3
        L5_3(L6_3, L7_3)
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_task
        L5_3(L6_3)
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.setup_info
        L5_3(L6_3)
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_defenders
        L5_3(L6_3)
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_bnt
      L0_3(L1_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L2_2 = L15_1.add_assignments_keys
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

L16_1.on_setup_defenders_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L2_2 = A0_2._timer
    L2_2 = L2_2 + 1
    A0_2._timer = L2_2
    L2_2 = A0_2.resource_label
    if L2_2 then
      L2_2 = A0_2.resource_label
      L3_2 = L2_2
      L2_2 = L2_2.update_value
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2._state
  if L2_2 ~= "rotten" then
    L2_2 = A0_2._state
    if L2_2 ~= "none" then
      goto lbl_31
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  ::lbl_31::
end

L16_1.update = L17_1

function L17_1(A0_2)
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

L16_1.update_task = L17_1

function L17_1(A0_2)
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
    L14_2 = L9_1.int_to_string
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
    L11_2 = L11_2.pet_pass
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

L16_1.update_speed_bnt = L17_1

function L17_1(A0_2)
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
  L3_2 = L6_1.pets_settings
  L3_2 = L3_2.assignments_start_cost
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_assignments_keys
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2 <= L4_2
  L2_2.stateSelected = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_speed_bnt
  L5_2(L6_2)
end

L16_1.update_bnt = L17_1

function L17_1(A0_2)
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

L16_1.calc_speed_price = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L5_1.assignments_take_task_reward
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
    L5_2 = "pet"
    L4_2.k1 = "assignments"
    L6_2 = tostring
    L7_2 = A0_2._task_def
    L7_2 = L7_2.complexity
    L6_2 = L6_2(L7_2)
    L4_2.k2 = L6_2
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

L16_1.take_rewards = L17_1

function L17_1(A0_2, A1_2)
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
    L6_2 = L6_2["assignment.pass.speed.required"]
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
      L5_2 = L15_1.need_more_gems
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

L16_1.on_speed_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.add_assignments_keys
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

L16_1.on_add_currency_MouseButtonClick = L17_1
return L16_1
