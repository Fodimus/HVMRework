local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "paragon_reset_modal"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/paragon/paid_reset.layout"
  A0_2.time = 0
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.paragon
  L5_2 = L3_2
  L4_2 = L3_2.get_lost_resets
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.lost_resets = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reset_label_descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["paragon.restart_descr"]
  L9_2 = "#0fe7ff"
  L10_2 = L4_2
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.lost_resets = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.update_timer
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_button
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_paid_info
  L6_2(L7_2)
end

L8_1.setup_ui = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.paragon
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "paid_lable"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_started
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L3_2.visible = false
    L4_2 = A0_2.root
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = A0_2.root
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    L7_2 = 145
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "restart"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L4_2.position
    L6_2 = L6_2.left
    L7_2 = 105
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
  else
    L5_2 = L2_2
    L4_2 = L2_2.get_paid_resets
    L7_2 = L1_2
    L6_2 = L1_2.server_time
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L3_2.visible = true
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["paragon.restart_paid_lb"]
    L8_2 = "#0fe7ff"
    L9_2 = L4_2
    L10_2 = "#ffffff"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2.count = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L3_2.caption = L5_2
  end
end

L8_1.setup_paid_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.paragon
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "restart"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_lost_resets
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if 0 < L5_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.restart"]
    L4_2.caption = L6_2
    A0_2.is_paid = nil
  else
    L7_2 = L3_2
    L6_2 = L3_2.get_paid_resets
    L8_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_1.pricing_system
    L7_2 = L7_2.by_times
    L8_2 = L6_2 + 1
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.paragon_restart
    L8_2 = L1_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.gems
    if L7_2 > L8_2 then
      L9_2 = L6_1.colors
      L9_2 = L9_2.insufficient
      if L9_2 then
        goto lbl_39
      end
    end
    L9_2 = ""
    ::lbl_39::
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["paragon.restart_format"]
    L13_2 = L9_2
    L14_2 = L7_2
    L15_2 = "#ffffff"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2.cost = L13_2
    L13_2 = TRSTR
    L13_2 = L13_2.icon_gems
    L11_2.currency = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L4_2.caption = L10_2
    A0_2.is_paid = true
  end
end

L8_1.update_button = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next_reset_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.paragon
  L6_2 = L4_2
  L5_2 = L4_2.get_reload_timeout
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 <= 0 then
    L6_2 = 86400
    L7_2 = L2_1.day_of_time
    L8_2 = -L5_2
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2 + 1
    L8_2 = L7_2 * L6_2
    L5_2 = L5_2 + L8_2
    L9_2 = L4_2
    L8_2 = L4_2.get_lost_resets
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.lost_resets
    L9_2 = L9_2 ~= L8_2
    A0_2.need_reload = L9_2
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["paragon.restart_time"]
  L9_2 = "#0fe7ff"
  L10_2 = L2_1.timediff_tostring
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L9_2 = L9_2 .. L10_2
  L7_2.time = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "timer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.timediff_tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L8_1.update_timer = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = L2_2 - 1
    L4_2 = A0_2
    L3_2 = A0_2.update_timer
    L3_2(L4_2)
  end
  A0_2.time = L2_2
  L3_2 = A0_2.need_reload
  if L3_2 then
    A0_2.need_reload = nil
    L4_2 = A0_2
    L3_2 = A0_2.setup_ui
    L3_2(L4_2)
  end
end

L8_1.update = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L2_2(L3_2)
  L2_2 = A0_2.is_paid
  if L2_2 then
    L2_2 = L5_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.paragon
    L6_2 = L4_2
    L5_2 = L4_2.get_paid_resets
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_1.pricing_system
    L6_2 = L6_2.by_times
    L7_2 = L5_2 + 1
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.paragon_restart
    L7_2 = L2_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    if L6_2 > L7_2 then
      L8_2 = L3_1.need_more_gems
      L9_2 = {}
      L9_2.cost = L6_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_ui
        L0_3(L1_3)
      end
      
      L9_2.wait_callback = L10_2
      L8_2(L9_2)
      return
    end
  end
  L2_2 = L7_1.reset_cooldown
  L3_2 = {}
  L3_2.type = "buy"
  L3_2.category = "paragon_restart"
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2.restart_paragon = true
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L8_1.on_restart_MouseButtonClick = L9_1
return L8_1
