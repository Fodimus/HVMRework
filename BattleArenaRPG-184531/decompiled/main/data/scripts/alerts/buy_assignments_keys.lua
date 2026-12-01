local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "alerts.buy_points_modal_base"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L8_1
L9_1 = L9_1(L10_1)
L9_1.name = "buy_assignments_keys"
L9_1.parent_visible = true

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "assignments_keys"
  A0_2.layout = "ui/alerts/buy_points.layout"
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_assignments_keys_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L1_1.pets_settings
  L3_2 = L3_2.assignments_keys_purchase_count
  A0_2.amount = L3_2
end

L9_1.get_action_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.buy_assignments_keys_max
  return L2_2
end

L9_1.get_resets = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "point"
  L2_2.category = "assignments_keys"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "purchase_assignments_keys"
    L3_2.k1 = "assignments_keys"
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_vip_level
    L5_2 = L5_2(L6_2)
    L3_2.k3 = L5_2
    L3_2[1] = L4_2
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.spent
    L6_2 = {}
    L6_2.currency = "gems"
    L7_2 = A0_2.info
    L7_2 = L7_2.cost
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.receive
    L6_2 = {}
    L6_2.currency = "assignments_keys"
    L7_2 = A0_2.amount
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.assignments_keys
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_button"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_1.current_scene
    L6_2 = L5_2
    L5_2 = L5_2.drop_resource
    L7_2 = {}
    L9_2 = L2_2
    L8_2 = L2_2.get_locker
    L10_2 = "assignments_keys"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.locker = L8_2
    L8_2 = L3_1.absolute_center
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L7_2.start_pos = L8_2
    L8_2 = A0_2.amount
    L7_2.count = L8_2
    L7_2.cmd = L1_2
    L5_2(L6_2, L7_2)
    L5_2 = ui_event_sound
    L6_2 = "tap_gui"
    L5_2(L6_2)
  end
end

L9_1.add_points = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_1.vip_levels
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.buy_assignments_keys_max
    L9_2 = A1_2.buy_assignments_keys_max
    if L8_2 > L9_2 then
      L2_2 = L7_2.level
      break
    end
  end
  if 0 < L2_2 then
    L3_2 = A1_2.level
    if L3_2 == 0 then
      L3_2 = require
      L4_2 = "window.vip_offer.vip_offer_modal"
      L3_2 = L3_2(L4_2)
      L3_2 = L3_2()
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
    else
      L3_2 = L6_1.need_vip_level
      L4_2 = {}
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["pet.NOT_ENOUGH_VIP_format"]
      L6_2.level = L2_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L4_2.text = L5_2
      
      function L5_2()
        local L0_3, L1_3, L2_3
        L0_3 = L5_1.instance
        L0_3 = L0_3.model
        L0_3 = L0_3.user
        L1_3 = L0_3
        L0_3 = L0_3.get_vip_level_settings
        L0_3 = L0_3(L1_3)
        L1_3 = A1_2.level
        L2_3 = L0_3.level
        if L1_3 < L2_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.add_points
          L1_3(L2_3)
        end
      end
      
      L4_2.wait_callback = L5_2
      L3_2(L4_2)
    end
  else
    L3_2 = L7_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L6_2 = "actions.cannot_purchase_"
    L7_2 = A0_2.point_name
    L8_2 = "_today"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L4_2.text = L5_2
    L3_2(L4_2)
  end
end

L9_1.check_vip_level_requirements = L10_1
return L9_1
