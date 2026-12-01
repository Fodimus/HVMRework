local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "how_get_pet"
L9_1.parent_visible = true

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/how_to_get_pet_window.layout"
  L2_2 = assert
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  A0_2.pet = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
  L2_2 = A0_2.pet
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L7_1.fill_layout
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = L7_1.fill_reward
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.pet
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_progress
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_advices
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_stone
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_actions
  L2_2(L3_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_stones
  L4_2 = A0_2.pet
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.stones_available
  if L2_2 ~= L3_2 then
    L3_2 = L1_2.model
    L3_2 = L3_2.pets
    L4_2 = A0_2.pet
    L4_2 = L4_2.id
    L3_2 = L3_2[L4_2]
    L5_2 = A0_2
    L4_2 = A0_2.setup_stone
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_progress
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.setup_advices
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_actions
    L4_2(L5_2)
  end
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.action = nil
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.pets
  L3_2 = A0_2.pet
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "choice_pet"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L2_2.def
  L5_2 = L5_2.soul_stone
  L6_2 = L5_2.id
  L7_2 = L4_2.active
  if L7_2 then
    L7_2 = L1_2.model
    L7_2 = L7_2.actions
    L7_2 = L7_2.choice_pet
    L8_2 = L7_2
    L7_2 = L7_2.get_reward_by_stone
    L9_2 = L6_2
    L10_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      A0_2.action = "choice_pet"
      L8_2 = A0_2
      L7_2 = A0_2.set_action
      L7_2(L8_2)
      return
    end
  end
end

L9_1.fill_actions = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_action"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_action"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = true
  L2_2.visible = true
  L3_2 = "#ffea70"
  L4_2 = TRSTR
  L4_2 = L4_2["how_to_get_quantum.hero_pack"]
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button_action_block"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.height
  L3_2 = L3_2 + 3
  L5_2 = A0_2
  L4_2 = A0_2.switch_widgets
  L6_2 = {}
  L7_2 = "button_assignments_block"
  L6_2[1] = L7_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.switch_widgets
  L6_2 = {}
  L7_2 = "button_action_block"
  L6_2[1] = L7_2
  L7_2 = -L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L9_1.set_action = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L8_2.left
      L11_2 = L8_2.top
      L11_2 = L11_2 + A2_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.position = L9_2
    end
  end
end

L9_1.switch_widgets = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "evo_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_stones
  L6_2 = A0_2.pet
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_required_soul_stones
  L5_2 = L5_2(L6_2)
  L2_2.progressRange = L5_2
  L2_2.progressPosition = L4_2
  L6_2 = L6_1.int_to_string
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = "/"
  L8_2 = L6_1.int_to_string
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L3_2.caption = L6_2
end

L9_1.fill_progress = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.pet
  L1_2 = L1_2.get_level
  L2_2 = nil
  L3_2 = nil
  L4_2 = pairs
  L5_2 = L2_1.assignments_summon
  L5_2 = L5_2.by_type
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.pet_arena
    if L1_2 <= L9_2 then
      if L3_2 then
        L9_2 = L8_2.pet_arena
        if not (L3_2 >= L9_2) then
          goto lbl_19
        end
      end
      L3_2 = L8_2.pet_arena
      L2_2 = L7_2
    end
    ::lbl_19::
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "get_info"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "alert.how_get.available_in_"
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_assignments_advice
  L4_2(L5_2)
end

L9_1.setup_advices = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "assignments"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_assignments"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_assignments"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
end

L9_1.setup_assignments_advice = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.pet
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.stones_available = L1_2
end

L9_1.setup_stone = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.action
  if L1_2 == "choice_pet" then
    L1_2 = require
    L2_2 = "window.actions.choice_pet"
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.pet
    L2_2 = L2_2.soul_stone_id
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.show
    L2_2(L3_2)
  end
end

L9_1.on_button_action_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "assignments"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L4_1.current_scene
    if L2_2 then
      L3_2 = L2_2.name
      if L3_2 == "AssignmentsScene" then
        L4_2 = L2_2
        L3_2 = L2_2.drop_modals
        L3_2(L4_2)
    end
    else
      L3_2 = L4_1
      L4_2 = L3_2
      L3_2 = L3_2.present
      L5_2 = "AssignmentsScene"
      L3_2(L4_2, L5_2)
    end
    L3_2 = L4_1.current_scene
    L4_2 = L3_2
    L3_2 = L3_2.get_fight_rect
    L5_2 = L8_1.assignments_complexity
    L5_2 = L5_2.hard
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L3_1.instance
      L4_2 = L4_2.advisor
      L5_2 = L4_2
      L4_2 = L4_2.show_advise
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

L9_1.on_button_assignments_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L2_2 then
    L6_2 = A0_2.notification_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = L5_2
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["stageselect.available_on_level"]
    L10_2.level = L4_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L9_1.show_locked_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "assignments"
  L1_2(L2_2, L3_2)
end

L9_1.on_button_assignments_block_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1
return L9_1
