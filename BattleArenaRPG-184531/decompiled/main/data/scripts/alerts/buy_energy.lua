local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "alerts.buy_points_modal_base"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L8_1
L9_1 = L9_1(L10_1)
L9_1.name = "buy_energy"
L10_1 = {}
L11_1 = "purchase_double_energy"
L10_1[1] = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "energy"
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
end

L9_1.update = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.buy_energy_max
  return L2_2
end

L9_1.get_resets = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = pairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A3_2.model
    L9_2 = L9_2.actions
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L8_2
    L12_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L9_2.active
    if L10_2 then
      L10_2 = true
      L11_2 = L9_2
      return L10_2, L11_2
    end
  end
  L4_2 = false
  L5_2 = nil
  return L4_2, L5_2
end

L9_1.check_action_in_gui = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_timer"
  L2_2 = L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = -1
  ::lbl_11::
  L4_2 = L2_2.size
  L4_2 = L4_2.width
  L5_2 = L2_2.position
  L5_2 = L5_2.left
  L5_2 = 2 * L5_2
  L4_2 = L4_2 + L5_2
  L4_2 = L3_2 * L4_2
  L5_2 = L3_2 * 15
  L5_2 = L4_2 + L5_2
  L2_2.visible = A1_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findSkinWidget
  L8_2 = "Caption"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L8_2 = L8_2 + L4_2
  L9_2 = L6_2.position
  L9_2 = L9_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = {}
  L8_2 = L6_2.size
  L8_2 = L8_2.width
  L8_2 = L8_2 - L5_2
  L9_2 = L6_2.size
  L9_2 = L9_2.height
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.size = L7_2
end

L9_1.enable_timer = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.action
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.end_at
  L3_2 = L3_2 - L2_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = "#FFFFFFx"
  L6_2 = L1_2.def
  L6_2 = L6_2.mul
  L5_2 = L5_2 .. L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "action_notification_text"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
  L7_2 = A0_2
  L6_2 = A0_2.enable_timer
  L8_2 = true
  L6_2(L7_2, L8_2)
  L6_2 = L7_1
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/common/baloon_title.layout"
  L10_2 = ""
  L11_2 = A0_2.root
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L6_2 = L6_2(L7_2)
  A0_2.timer_popup = L6_2
end

L9_1.add_timer = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.action
  if L1_2 then
    L1_2 = L5_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L5_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = A0_2.action
    L4_2 = L4_2.name
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = L2_2.active
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.enable_timer
      L5_2 = false
      L3_2(L4_2, L5_2)
      A0_2.action = nil
      return
    end
    L3_2 = L2_2.end_at
    L3_2 = L3_2 - L1_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer_caption"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L6_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
end

L9_1.update_timer = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_action_in_gui
  L5_2 = L2_2
  L6_2 = L10_1
  L7_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    A0_2.action = L4_2
    L6_2 = A0_2
    L5_2 = A0_2.add_timer
    L5_2(L6_2)
  end
end

L9_1.check_actions = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_energy_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "purchase_double_energy"
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L4_1.energy_points_purchase_count
  L5_2 = L3_2.mul
  L4_2 = L4_2 * L5_2
  A0_2.amount = L4_2
end

L9_1.get_action_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "point"
  L2_2.category = "energy"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.spent
    L5_2 = {}
    L5_2.currency = "gems"
    L6_2 = A0_2.info
    L6_2 = L6_2.cost
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_energy"
    L6_2 = L5_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.gems
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.receive
    L5_2 = {}
    L5_2.currency = "energy"
    L6_2 = A0_2.amount
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_energy"
    L6_2 = L5_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.energy
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "buy_button"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_1.current_scene
    L5_2 = L4_2
    L4_2 = L4_2.drop_resource
    L6_2 = {}
    L8_2 = L2_2
    L7_2 = L2_2.get_locker
    L9_2 = "energy"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.locker = L7_2
    L7_2 = L2_1.absolute_center
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2.start_pos = L7_2
    L7_2 = A0_2.amount
    L6_2.count = L7_2
    L6_2.cmd = L1_2
    L4_2(L5_2, L6_2)
    L4_2 = ui_event_sound
    L5_2 = "tap_gui"
    L4_2(L5_2)
  end
end

L9_1.add_points = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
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
  L7_2 = L7_2.name
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_action_timer_MouseButtonClick = L11_1
return L9_1
