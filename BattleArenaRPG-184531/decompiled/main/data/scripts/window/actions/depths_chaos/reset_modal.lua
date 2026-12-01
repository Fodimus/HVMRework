local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "depths_chaos_reset"
L9_1.parent_visible = true

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/depths_chaos/reset_window.layout"
  A0_2.time = 0
  A0_2.by_gems = false
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attack_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.attack_label = L1_2
  L1_2 = L3_1.configure_depths_chaos_attack_label
  L2_2 = A0_2.attack_label
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "gems_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gems_label = L1_2
  L1_2 = L3_1.configure_gems_label
  L2_2 = A0_2.gems_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_checkbox
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L4_2 = L2_2
  L3_2 = L2_2.get_last_point
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.last_stage
  L4_2 = L4_2(L5_2)
  if L4_2 and L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_completed
    L4_2 = L4_2(L5_2)
    A0_2.lock_gems = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_ui
  L4_2(L5_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_depths_chaos_attack_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.next_get_time
  A0_2.next_get_time = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reset_label_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.depths_chaos_map
  L5_2 = L5_2.state
  L5_2 = L5_2.stage
  L6_2 = A0_2.by_gems
  if L6_2 then
    L6_2 = "depths_chaos.restart_gems_descr"
    if L6_2 then
      goto lbl_26
    end
  end
  L6_2 = "depths_chaos.restart_attack_descr"
  ::lbl_26::
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2[L6_2]
  L10_2 = "(#0fe7ff"
  L11_2 = L5_2
  L12_2 = "#ffffff)"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.page = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L4_2.caption = L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "gems_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.by_gems
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "attack_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.by_gems
  L8_2 = not L8_2
  L7_2.visible = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.update_timer
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_button
  L7_2(L8_2)
end

L9_1.setup_ui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "next_reset_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.get_next_reset_time
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 - L3_2
  if L6_2 <= 0 then
    L7_2 = 86400
    L8_2 = L2_1.day_of_time
    L9_2 = -L6_2
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2 + 1
    L9_2 = L8_2 * L7_2
    L6_2 = L6_2 + L9_2
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_event.restart_at"]
  L10_2 = "#0fe7ff"
  L11_2 = L2_1.timediff_tostring
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 .. L11_2
  L8_2.time = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L1_2.caption = L7_2
  L7_2 = A0_2.next_get_time
  if L3_2 > L7_2 then
    A0_2.need_reload = true
  end
end

L9_1.update_timer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "restart"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.by_gems
  L5_2 = not L5_2
  L4_2.visible = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.get_reset_cost
  L7_2 = L2_2
  L8_2 = false
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_depths_chaos_attack
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 > L7_2 then
    L8_2 = L6_1.colors
    L8_2 = L8_2.insufficient
    if L8_2 then
      goto lbl_29
    end
  end
  L8_2 = ""
  ::lbl_29::
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.restart_format"]
  L12_2 = L8_2
  L13_2 = L5_2
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.cost = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2.icon_depths_chaos_attack
  L10_2.currency = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L4_2.caption = L9_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "restart_by_gems"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.by_gems
  L9_2.visible = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.get_reset_cost
  L12_2 = L2_2
  L13_2 = true
  L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
  L6_2 = L11_2
  L5_2 = L10_2
  L10_2 = L1_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.resources
  L7_2 = L10_2.gems
  if L5_2 > L7_2 then
    L10_2 = L6_1.colors
    L10_2 = L10_2.insufficient
    if L10_2 then
      goto lbl_67
      L8_2 = L10_2 or L8_2
    end
  end
  L8_2 = ""
  ::lbl_67::
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["paragon.restart_format"]
  L13_2 = L8_2
  L14_2 = L5_2
  L15_2 = "#ffffff"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L11_2.cost = L13_2
  L13_2 = TRSTR
  L13_2 = L13_2.icon_gems
  L11_2.currency = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
end

L9_1.update_button = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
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
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_reload
  if L2_2 then
    A0_2.need_reload = nil
    L3_2 = A0_2
    L2_2 = A0_2.setup_ui
    L2_2(L3_2)
  end
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.do_restart_click
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_restart_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.do_restart_click
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_restart_by_gems_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L4_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.depths_chaos
  L7_2 = L5_2
  L6_2 = L5_2.get_reset_cost
  L8_2 = L4_2
  L9_2 = A2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if A2_2 then
    L8_2 = L3_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.gems
    if L6_2 > L8_2 then
      L9_2 = L3_1.need_more_gems
      L10_2 = {}
      L10_2.cost = L6_2
      L9_2(L10_2)
      return
    end
  else
    L8_2 = L3_2.model
    L8_2 = L8_2.user
    L9_2 = L8_2
    L8_2 = L8_2.get_depths_chaos_attack
    L10_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2)
    if L6_2 > L8_2 then
      L9_2 = L3_1.add_depths_chaos_attack
      L9_2()
      return
    end
  end
  L8_2 = nil
  L9_2 = L3_2.depths_chaos
  L10_2 = L9_2
  L9_2 = L9_2.current_map_is_finished
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    L9_2 = L3_2.depths_chaos
    L10_2 = L9_2
    L9_2 = L9_2.get_all_units_in_squad
    L9_2 = L9_2(L10_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.is_dead
      if not L15_2 then
        L8_2 = true
        break
      end
    end
  end
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hero_event.restart_alert"]
    L10_2 = L5_1.show
    L11_2 = {}
    L11_2.text = L9_2
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["hero_event.restart"]
    L12_2.text = L13_2
    
    function L13_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.do_restart
      L2_3 = A2_2
      L0_3(L1_3, L2_3)
    end
    
    L12_2.on = L13_2
    L11_2.ok = L12_2
    L12_2 = {}
    L12_2.red = true
    L11_2.cancel = L12_2
    L10_2(L11_2)
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.do_restart
  L11_2 = A2_2
  L9_2(L10_2, L11_2)
end

L9_1.do_restart_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = "gems_restart"
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = "restart"
  ::lbl_7::
  A0_2.accepted = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L9_1.do_restart = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.gems_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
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
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.lock_gems
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["depths_chaos.complete_map.alert"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A0_2.by_gems
  L2_2 = not L2_2
  A0_2.by_gems = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_checkbox
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L2_2(L3_2)
end

L9_1.on_checkbox_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "checkbox"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "selector"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.by_gems
  L1_2.visible = L2_2
  L2_2 = A0_2.by_gems
  if L2_2 then
    L2_2 = "#ffffff"
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = "#969696"
  ::lbl_17::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "checkbox_lb"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.setProperty
  L6_2 = "TextColour"
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L9_1.update_checkbox = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L8_1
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
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L10_1
return L9_1
