local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.context"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)
L11_1.name = "spaceport_paid_reset"

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/spaceport/paid_reset.layout"
  A0_2.time = 0
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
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
  L8_2 = L4_2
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

L11_1.enable_timer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.scene
  L1_2 = L1_2.notification_label
  L1_2 = L1_2.action
  L2_2 = L10_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.end_at
  L3_2 = L3_2 - L2_2
  L4_2 = L1_2.name
  A0_2.action = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = "#FFFFFF+"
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
  L6_2 = L6_1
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

L11_1.add_timer = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.action
  if L2_2 then
    L2_2 = L10_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = A0_2.scene
    L4_2 = L4_2.notification_label
    L4_2 = L4_2.action
    L4_2 = L4_2.name
    L5_2 = A1_2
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
    L3_2 = L3_2 - A1_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer_caption"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
end

L11_1.update_timer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.scene
  L1_2 = L1_2.notification_label
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.add_timer
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L10_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L10_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.max_spaceport_refreshes
  L4_2 = L10_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.spaceport
  L5_2 = L4_2
  L4_2 = L4_2.get_paid_reset_count
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.pricing_system
  L5_2 = L5_2.by_times
  L6_2 = L4_2 + 1
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.spaceport_reset
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "paid_reset_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["spaceport.paid_retries_format"]
  L10_2 = L4_1.format_vip
  L11_2 = L2_2.level
  L10_2 = L10_2(L11_2)
  L8_2.vip_level = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L2_2.max_spaceport_refreshes
  if L4_2 < L6_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buy"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["alert.buy_sp_attemt.button_text"]
    L8_2.price = L5_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
    A0_2.go_to_vip_shop = false
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buy"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["vip_info.upgrade_vip"]
    L6_2.caption = L7_2
    A0_2.go_to_vip_shop = true
    L6_2 = L10_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.get_vip_level_settings
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.is_last
    if L6_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "buy"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.enabled = false
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.progressRange = L3_2
  L6_2.progressPosition = L4_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tostring
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = tostring
  L11_2 = L3_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.reload_caption
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "next_reset_label"
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L11_1.setup_ui = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.go_to_vip_shop
  if L2_2 then
    L2_2 = require
    L3_2 = "window.vip.vip_shop_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  else
    L2_2 = L10_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L10_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.spaceport
    L4_2 = L3_2
    L3_2 = L3_2.get_paid_reset_count
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2 + 1
    L4_2 = L7_1.pricing_system
    L4_2 = L4_2.by_times
    L4_2 = L4_2[L3_2]
    L4_2 = L4_2.spaceport_reset
    L5_2 = L10_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    if L4_2 > L5_2 then
      L6_2 = L5_1.need_more_gems
      L7_2 = {}
      L7_2.cost = L4_2
      L6_2(L7_2)
      return
    end
    L6_2 = L9_1.reset_cooldown
    L7_2 = {}
    L7_2.type = "reset"
    L7_2.category = "spaceport"
    L6_2 = L6_2(L7_2)
    L7_2 = L10_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.execute
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L10_2 = L8_1.currency
      L10_2 = L10_2._tostring
      L11_2 = L6_2.currency
      L10_2 = L10_2[L11_2]
      L9_2.currency = L10_2
      L10_2 = L6_2.spent_currency
      L9_2.amount = L10_2
      L10_2 = {}
      L11_2 = "reset_spaceport"
      L10_2[1] = L11_2
      L9_2.mechanics = L10_2
      L10_2 = L10_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.resources
      L11_2 = L8_1.currency
      L11_2 = L11_2._tostring
      L12_2 = L6_2.currency
      L11_2 = L11_2[L12_2]
      L10_2 = L10_2[L11_2]
      L9_2.value = L10_2
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.close
      L7_2(L8_2)
    else
      return
    end
  end
end

L11_1.on_buy_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L10_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L10_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L5_2 = L3_2
  L4_2 = L3_2.get_reload_timeout
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["spaceport.restart_time"]
  L8_2 = "#0fe7ff"
  L9_2 = L3_1.timediff_tostring
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  A1_2.caption = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_timer
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
end

L11_1.reload_caption = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = L2_2 - 1
    L4_2 = A0_2
    L3_2 = A0_2.reload_caption
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "next_reset_label"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  A0_2.time = L2_2
end

L11_1.update = L12_1

function L12_1(A0_2)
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
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_action_timer_MouseButtonClick = L12_1
return L11_1
