local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.load_ui"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.busy_indicator"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.bastion.player_item"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "platform.social"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = 40

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.container = A1_2
  A0_2.layout = "ui/bastion/class_active.layout"
  A0_2.parent = A2_2
  L3_2 = A2_2.window
  A0_2.window = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_layout
  L3_2(L4_2)
  L3_2 = {}
  A0_2.members = L3_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = L3_1.loadLayout
  L3_2 = {}
  L4_2 = assert
  L5_2 = A0_2.layout
  L4_2 = L4_2(L5_2)
  L3_2.name = L4_2
  L4_2 = A0_2.container
  L3_2.parent = L4_2
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.root = L1_2
  L1_2 = L3_1.bindEvents
  L2_2 = A0_2.root
  L3_2 = A0_2.__index
  L4_2 = A0_2
  L5_2 = nil
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = L4_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy_indicator"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy_indicator = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "members_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.members_container = L1_2
  L1_2 = A0_2.item_popup
  if not L1_2 then
    L1_2 = L5_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
  end
end

L10_1.load_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = true
end

L10_1.activate = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = false
end

L10_1.deactivate = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.update_phase
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.is_wait_info
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.busy_indicator
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.hide_info
    L2_2(L3_2)
    L2_2 = A0_2.items
    if L2_2 then
      L2_2 = A0_2.items
      L2_2 = #L2_2
      if L2_2 then
        goto lbl_24
      end
    end
    L2_2 = A0_2.members_container
    L2_2.visible = false
    goto lbl_36
    ::lbl_24::
    A0_2.members_visible = "hide"
  else
    L2_2 = A0_2.busy_indicator
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.show_info
    L2_2(L3_2)
    L2_2 = A0_2.members_container
    L2_2.visible = true
    L3_2 = A0_2
    L2_2 = A0_2.update_content
    L2_2(L3_2)
    A0_2.members_visible = nil
  end
  ::lbl_36::
  L3_2 = A0_2
  L2_2 = A0_2.update_status
  L2_2(L3_2)
end

L10_1.fill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.phase
  A0_2.last_phase = L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.get_active_phase
  L2_2 = L2_2(L3_2)
  A0_2.phase = L2_2
  L2_2 = A0_2.phase
  if L2_2 then
    L2_2 = A0_2.phase
    L3_2 = L1_1.bastion_settings
    L3_2 = L3_2.phases
    if L2_2 > L3_2 then
      A0_2.phase = nil
    end
  end
end

L10_1.update_phase = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._hide_info
  if L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "finish_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "attacks_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "phase_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "finish_place_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "multy_label"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.get_active_type_def
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["bastion.champion_multy_info"]
  if L7_2 then
    L11_2 = L7_2.multiplicator
    if L11_2 then
      goto lbl_39
    end
  end
  L11_2 = 1
  ::lbl_39::
  L9_2.bonus = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L6_2.caption = L8_2
  L6_2.visible = false
  L9_2 = L1_2
  L8_2 = L1_2.is_completed
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L1_2
    L8_2 = L1_2.get_model
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2
    L8_2 = L8_2.get_place
    L8_2 = L8_2(L9_2)
    L3_2.visible = false
    L4_2.visible = false
    if L8_2 then
      L2_2.visible = true
      L5_2.visible = true
      L10_2 = L5_2
      L9_2 = L5_2.findWidget
      L11_2 = "label"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = TRSTR
      L10_2 = L10_2["bastion.user_place_lable"]
      L11_2 = "#67ef54 "
      L12_2 = L8_2
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2.caption = L10_2
    else
      L2_2.visible = false
      L5_2.visible = false
    end
  else
    L9_2 = L1_2
    L8_2 = L1_2.wait_completed
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L3_2.visible = false
      L4_2.visible = false
      L2_2.visible = false
      L5_2.visible = true
      L9_2 = L5_2
      L8_2 = L5_2.findWidget
      L10_2 = "label"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = TRSTR
      L9_2 = L9_2["bastion.phase.wait"]
      L8_2.caption = L9_2
    else
      L2_2.visible = false
      L5_2.visible = false
      L3_2.visible = true
      L4_2.visible = true
      L9_2 = L1_2
      L8_2 = L1_2.is_multy
      L8_2 = L8_2(L9_2)
      L6_2.visible = L8_2
    end
  end
end

L10_1.update_status = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_members
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_attacks_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_phase_panel
  L1_2(L2_2)
end

L10_1.update_content = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_members
  L1_2(L2_2)
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.start_thread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_members
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.update_members = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.items
  A0_2.old_items = L1_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.get_players
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = L1_1.bastion_settings
  L4_2 = L4_2.members
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    if L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.items
      L10_2 = L6_1
      L11_2 = A0_2
      L12_2 = L7_2
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L10_1.fill_members = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.members_container
  L2_2 = A0_2.items
  L2_2 = #L2_2
  L2_2 = 0 < L2_2
  L1_2.visible = L2_2
  L2_2 = nil
  L3_2 = A0_2.old_items
  if L3_2 then
    L3_2 = A0_2.old_items
    L3_2 = #L3_2
    if 0 < L3_2 then
      L3_2 = A0_2.members_visible
      if L3_2 == "hide" then
        L2_2 = true
        L3_2 = ipairs
        L4_2 = A0_2.old_items
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L9_2 = L7_2
          L8_2 = L7_2.anim_hide
          L8_2(L9_2)
        end
        L3_2 = L0_1.pause
        L4_2 = 0.2
        L3_2(L4_2)
      end
    end
  end
  L4_2 = L1_2
  L3_2 = L1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = L11_1
  L4_2 = 2
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A0_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.create_widget
    L13_2 = L1_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = 0
    L14_2 = L3_2 * L5_2
    L14_2 = L4_2 + L14_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L11_2.visible = true
    L5_2 = L5_2 + 1
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L1_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = L3_2 * L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.canvasSize = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.update_members_layout
  L6_2(L7_2)
  if L2_2 then
    L6_2 = ipairs
    L7_2 = A0_2.items
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = L10_2
      L11_2 = L10_2.set_hide
      L11_2(L12_2)
      L12_2 = L10_2
      L11_2 = L10_2.anim_show
      L11_2(L12_2)
    end
    L6_2 = L0_1.pause
    L7_2 = 0.2
    L6_2(L7_2)
  end
end

L10_1.setup_members = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.items
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_widget
    L6_2(L7_2)
  end
end

L10_1.update_members_layout = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.check_server_update
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.item_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "atk"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["server_is_update.popup"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = L3_2.bastion
  L6_2 = L4_2
  L5_2 = L4_2.can_attack_opponent
  L7_2 = A0_2.phase
  L8_2 = A2_2.uid
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L7_2 = A0_2.parent
    L7_2 = L7_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = require
      L1_3 = "window.bastion.battle_start_modal"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L2_3 = A0_2.phase
      L3_3 = A2_2.uid
      L1_3 = L1_3(L2_3, L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      L2_3 = L1_3.accepted_data
      if L2_3 then
        L2_3 = L4_2
        L3_3 = L2_3
        L2_3 = L2_3.get_user
        L2_3 = L2_3(L3_3)
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.send_event
        L5_3 = "bastion_battle_start"
        L6_3 = {}
        L6_3.mechanics = "bastion"
        L7_3 = A2_2.scores
        L6_3.k2 = L7_3
        L7_3 = A2_2.level
        L6_3.k3 = L7_3
        L7_3 = L4_2
        L8_3 = L7_3
        L7_3 = L7_3.get_active_id
        L7_3 = L7_3(L8_3)
        L6_3.type = L7_3
        L7_3 = L4_2
        L8_3 = L7_3
        L7_3 = L7_3.get_current_season_id
        L9_3 = L3_2
        L10_3 = L9_3
        L9_3 = L9_3.server_time
        L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3)
        L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
        L6_3.item = L7_3
        L7_3 = L2_3.scores
        L6_3.value = L7_3
        L7_3 = A2_2.uid
        L6_3.uid2 = L7_3
        L3_3(L4_3, L5_3, L6_3)
        L3_3 = L1_3.accepted_data
        L3_3 = L3_3.battle
        L4_3 = L3_3.start_heroes
        L5_3 = application
        L5_3 = L5_3.stat
        L6_3 = L5_3
        L5_3 = L5_3.send_event
        L7_3 = "battle_start"
        L8_3 = {}
        L8_3.mechanics = "bastion"
        L9_3 = L3_3.order_id
        L8_3.k2 = L9_3
        L9_3 = L4_2
        L10_3 = L9_3
        L9_3 = L9_3.get_active_id
        L9_3 = L9_3(L10_3)
        L8_3.type = L9_3
        L9_3 = L4_2
        L10_3 = L9_3
        L9_3 = L9_3.get_current_season_id
        L11_3 = L3_2
        L12_3 = L11_3
        L11_3 = L11_3.server_time
        L11_3, L12_3 = L11_3(L12_3)
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L8_3.item = L9_3
        L9_3 = #L4_3
        L8_3.count = L9_3
        L9_3 = A2_2.uid
        L8_3.uid2 = L9_3
        L5_3(L6_3, L7_3, L8_3)
        L5_3 = L9_1.send_gameplay_event
        if L5_3 then
          L5_3 = L9_1.send_gameplay_event
          L6_3 = "start"
          L5_3(L6_3)
        end
        L5_3 = L8_1
        L6_3 = L5_3
        L5_3 = L5_3.present
        L7_3 = "BastionBattleScene"
        L8_3 = L1_3.accepted_data
        L5_3(L6_3, L7_3, L8_3)
      end
    end
    
    L7_2(L8_2, L9_2)
  else
    L7_2 = A0_2.item_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "atk"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = TRSTR
    L11_2 = "bastion.attack_error."
    L12_2 = L6_2
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L7_2(L8_2, L9_2, L10_2)
  end
end

L10_1.on_atk_click = L12_1

function L12_1(A0_2)
  local L1_2
  A0_2.members_visible = nil
end

L10_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.on_hide = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.on_close = L12_1

function L12_1(A0_2, A1_2)
end

L10_1.update = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.fill
  L2_2(L3_2)
end

L10_1.update_current_state = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "blades_animation"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/tournament_request.nxa"
  L4_2.scale = 0.04
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.parent
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.blades_skeleton = L3_2
  L4_2 = A0_2.phase
  if L4_2 then
    L4_2 = L2_1.instance
    L4_2 = L4_2.bastion
    L5_2 = L4_2
    L4_2 = L4_2.get_model
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.get_phase_battle
    L6_2 = A0_2.phase
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2.phase
  if L5_2 and not L4_2 then
    L5_2 = A0_2.blades_skeleton
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = "IdleIcon"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2.blades_skeleton
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = "StopIcon"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
  A0_2.is_attacked = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "attacks_widget"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "attacks_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = fonts
  L8_2 = L6_2.fontName
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2
  L7_2 = L7_2.GetTextWidth
  L9_2 = L6_2.caption
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 20
  L9_2 = L5_2.size
  L9_2 = L9_2.width
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L7_2
  L12_2 = L9_2 - L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2 + L8_2
  L11_2 = L9_2 - L11_2
  L11_2 = L11_2 / 2
  L12_2 = {}
  L13_2 = L11_2
  L14_2 = L6_2.position
  L14_2 = L14_2.top
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2.position = L12_2
  L12_2 = {}
  L13_2 = L10_2
  L14_2 = L6_2.size
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2.size = L12_2
  L12_2 = L3_2.transform
  L13_2 = {}
  L14_2 = L11_2 + L10_2
  L14_2 = L14_2 - 2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.Translate = L13_2
  L13_2 = L1_2
  L12_2 = L1_2.AddObject
  L14_2 = L3_2.container
  L12_2(L13_2, L14_2)
  L2_2.object = L1_2
end

L10_1.create_blade_animation = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.phase
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.bastion
    L2_2 = L1_2
    L1_2 = L1_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.get_phase_battle
    L3_2 = A0_2.phase
    L1_2 = L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attacks_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["window.tournament.attackpoints_anim"]
  if L1_2 then
    L6_2 = 0
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = 1
  ::lbl_25::
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2.blades_skeleton
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.create_blade_animation
    L3_2(L4_2)
  end
  L3_2 = A0_2.blades_skeleton
  if L3_2 and L1_2 then
    L3_2 = A0_2.is_attacked
    if L3_2 ~= L1_2 then
      L3_2 = A0_2.blades_skeleton
      L3_2 = L3_2.controller
      L4_2 = L3_2
      L3_2 = L3_2.StartAnimation
      L5_2 = "StopIcon"
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L3_2 = A0_2.blades_skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = "IdleIcon"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.setup_attacks_block = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "phase_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.get_phase_info_text
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L4_2
  L1_2.caption = L3_2
  if L2_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.Align
    L3_2 = L3_2.parse
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L1_2.textAlign = L3_2
  end
end

L10_1.update_phase_panel = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.bastion
  L5_2 = L3_2
  L4_2 = L3_2.is_completed
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_model
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.get_place
    L5_2 = L5_2(L6_2)
    L6_2 = "#efd955"
    L7_2 = TRSTR
    L7_2 = L7_2["tournament.finished"]
    L8_2 = "#ffffff\n"
    L6_2 = L6_2 .. L7_2 .. L8_2
    if not L5_2 then
      L8_2 = L3_2
      L7_2 = L3_2.update_info
      L7_2(L8_2)
    end
    L8_2 = L3_2
    L7_2 = L3_2.is_wait_info
    L7_2 = L7_2(L8_2)
    L7_2 = L6_2 or L7_2
    if L7_2 or not L6_2 then
      L7_2 = ""
    end
    L8_2 = "Center"
    return L7_2, L8_2
  else
    L4_2 = A0_2.phase
    if not L4_2 then
      L4_2 = ""
      L5_2 = "Center"
      return L4_2, L5_2
    else
      L5_2 = L3_2
      L4_2 = L3_2.can_attack
      L6_2 = A0_2.phase
      L4_2, L5_2 = L4_2(L5_2, L6_2)
      L6_2 = {}
      L7_2 = A0_2.phase
      L6_2.phase = L7_2
      L7_2 = L1_1.bastion_settings
      L7_2 = L7_2.phases
      L6_2.total_phases = L7_2
      if L4_2 then
        if A1_2 then
          L7_2 = L0_1.format
          L8_2 = TRSTR
          L8_2 = L8_2["bastion.full_phase_format_descr"]
          L9_2 = L6_2
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            goto lbl_62
          end
        end
        L7_2 = L0_1.format
        L8_2 = TRSTR
        L8_2 = L8_2["bastion.phase_format"]
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        ::lbl_62::
        L8_2 = L7_2
        L9_2 = "Center"
        return L8_2, L9_2
      else
        if A1_2 then
          L7_2 = TRSTR
          L7_2 = L7_2["tournament.phase.wait_info"]
          if L7_2 then
            goto lbl_77
          end
        end
        L7_2 = L0_1.format
        L8_2 = TRSTR
        L8_2 = L8_2["tournament.phase.wait_phase_change"]
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        ::lbl_77::
        L8_2 = "Left"
        return L7_2, L8_2
      end
    end
  end
end

L10_1.get_phase_info_text = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.item_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_phase_info_text
  L7_2 = true
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L10_1.on_phase_panel_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.item_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["bastion.atack_title"]
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["bastion.atack_descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.on_attacks_panel_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.bastion.replays_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L10_1.on_results_btn_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L2_2 = L1_2
  L1_2 = L1_2.finish
  L1_2(L2_2)
end

L10_1.on_finish_btn_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.is_completed
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  else
    L3_2 = L1_2
    L2_2 = L1_2.is_active
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.can_attack
      L4_2 = A0_2.phase
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L10_1.get_need_notification = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = "finish_btn"
  L3_2 = "attacks_panel"
  L4_2 = "phase_panel"
  L5_2 = "finish_place_panel"
  L6_2 = "multy_label"
  L7_2 = "results_btn"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = false
    end
  end
  A0_2._hide_info = true
end

L10_1.hide_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = "results_btn"
  L1_2[1] = L2_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = true
    end
  end
  A0_2._hide_info = nil
end

L10_1.show_info = L12_1
return L10_1
