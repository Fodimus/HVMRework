local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.actions.special_actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap_credits"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.modal_base"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.item_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.anim.money_get"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.time"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.vip.vip_description_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.vip.vip_info_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.vip.vip_chest_panel"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.vip.vip_cell_donate"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.vip.vip_cell_subscribe"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.vip.vip_cell_energy_subscribe"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "window.vip.vip_cell_legend_subscribe"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "window.vip.vip_cell_subscribe_autoprolongation"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "window.vip.vip_cell_month"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "window.vip.vip_bonus_cell_month"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "window.vip.vip_subscription_panel"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "window.vip.vip_cell_weekly_hero"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "window.vip.vip_cell_sale_day"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "ui.anim.icon"
L31_1 = L31_1(L32_1)
L32_1 = require
L33_1 = "window.vip.vip_champion_panel"
L32_1 = L32_1(L33_1)
L33_1 = require
L34_1 = "window.vip.week_of_gifts_panel"
L33_1 = L33_1(L34_1)
L34_1 = L0_1.class
L35_1 = L10_1
L34_1 = L34_1(L35_1)
L34_1.name = "vip_shop_modal"

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = L34_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/vip_shop/window.layout"
end

L34_1._init = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L34_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/vip_shop/card_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.card_popup = L1_2
  L1_2 = {}
  A0_2.elements = L1_2
  A0_2.has_monthly_offer = false
  L1_2 = {}
  A0_2.weekly_params = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_credits
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L32_1
  L3_2 = A0_2
  L4_2 = A0_2.root
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._vip_champion_panel = L2_2
  L2_2 = L20_1
  L3_2 = A0_2
  L4_2 = A0_2.root
  L5_2 = true
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._vip_chest_panel = L2_2
  L2_2 = L28_1
  L3_2 = A0_2
  L4_2 = A0_2.root
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._vip_subscription_panel = L2_2
  A0_2._week_of_gifts_panel_visible = nil
  L2_2 = L33_1
  L3_2 = A0_2
  L4_2 = A0_2.root
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._week_of_gifts_panel = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_week_of_gifts_layout
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_progress
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_items
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.send_open_stat
  L2_2(L3_2)
end

L34_1.on_show = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "credits_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L1_2.visible = true
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "credits_balance"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L12_1.int_to_string
    L4_2 = L5_1
    L5_2 = L4_2
    L4_2 = L4_2.get_balance
    L4_2, L5_2 = L4_2(L5_2)
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = " "
    L5_2 = TRSTR
    L5_2 = L5_2.icon_credits
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
  else
    L1_2.visible = false
  end
end

L34_1.setup_credits = L35_1

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1.baseclass
  L2_2 = L2_2.show
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_list"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L2_2.absolutePosition
      L4_2 = L4_2.top
      L5_2 = L3_2.absolutePosition
      L5_2 = L5_2.top
      L5_2 = L5_2 - L4_2
      L5_2 = L5_2 - 24
      L2_2.scroll = L5_2
    end
  end
end

L34_1.show_with_scroll = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L2_2.k2 = "bank"
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L34_1.send_open_stat = L35_1

function L35_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.card_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.weekly_params
  if L1_2 then
    L1_2 = A0_2.weekly_params
    L1_2 = L1_2.popup
    if L1_2 then
      L1_2 = A0_2.weekly_params
      L1_2 = L1_2.popup
      L2_2 = L1_2
      L1_2 = L1_2.close
      L1_2(L2_2)
    end
  end
  L1_2 = L34_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L34_1.on_close = L35_1

function L35_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L34_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_progress
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_credits
  L1_2(L2_2)
end

L34_1.on_show_modal = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._vip_chest_panel
  L2_2 = L1_2
  L1_2 = L1_2.update
  L1_2(L2_2)
  L1_2 = A0_2._vip_subscription_panel
  L2_2 = L1_2
  L1_2 = L1_2.update
  L1_2(L2_2)
end

L34_1.setup_chest = L35_1

function L35_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.level
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "current_vip_level"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._vip_chest_panel
  L3_2 = L3_2.compact_mode
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "current_vip_level_prefix"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2.textSize
    L4_2 = L4_2.width
    L5_2 = L3_2.width
    if L4_2 < L5_2 then
      L5_2 = L3_2.width
      L5_2 = L5_2 - L4_2
      L6_2 = MyGUI
      L6_2 = L6_2.IntSize
      L7_2 = L4_2
      L8_2 = L3_2.height
      L6_2 = L6_2(L7_2, L8_2)
      L3_2.size = L6_2
      L6_2 = MyGUI
      L6_2 = L6_2.IntPoint
      L7_2 = L2_2.left
      L7_2 = L7_2 - L5_2
      L8_2 = L2_2.top
      L6_2 = L6_2(L7_2, L8_2)
      L2_2.position = L6_2
    end
  end
  L3_2 = L14_1.format_vip
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = L6_1.vip_levels
  L3_2 = L3_2.by_level
  L4_2 = L1_2 + 1
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "current_vip_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "progress_label"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 then
    L6_2 = L3_2.required_base_crystal
    L7_2 = L1_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.stats
    L7_2 = L7_2.vip_points
    L4_2.progressRange = L6_2
    L4_2.progressPosition = L7_2
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["vip_shop.vip_points_progress_format"]
    L11_2 = L12_1.int_to_string
    L12_2 = L7_2
    L11_2 = L11_2(L12_2)
    L9_2.points_have = L11_2
    L11_2 = L12_1.int_to_string
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L9_2.points_req = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L5_2.caption = L8_2
  else
    L4_2.progressRange = 100
    L4_2.progressPosition = 100
    L6_2 = TRSTR
    L6_2 = L6_2["vip_info.maximum"]
    L5_2.caption = L6_2
  end
  L6_2 = A0_2._vip_champion_panel
  L7_2 = L6_2
  L6_2 = L6_2.refresh
  L6_2(L7_2)
  L6_2 = A0_2._week_of_gifts_panel
  L7_2 = L6_2
  L6_2 = L6_2.refresh
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_week_of_gifts_layout
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_chest
  L6_2(L7_2)
end

L34_1.update_progress = L35_1

function L35_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L7_1.donate_state
  L3_2 = L3_2.disabled
  if A1_2 == L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.disabled
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L7_1.donate_state
  L3_2 = L3_2.available
  if A1_2 == L3_2 then
    L3_2 = L6_1.subscription_upgrade
    L3_2 = L3_2.by_upgrade_id
    L4_2 = A0_2.id
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = false
      return L3_2
    end
    L3_2 = A0_2.type
    L4_2 = L7_1.donate_type
    L4_2 = L4_2.autoprolongation_subscribe
    if L3_2 == L4_2 then
      L3_2 = false
      return L3_2
    end
    L3_2 = A0_2.type
    L4_2 = L7_1.donate_type
    L4_2 = L4_2.sale_day
    if L3_2 == L4_2 then
      L3_2 = L1_1.instance
      L4_2 = L3_2.model
      L4_2 = L4_2.actions
      L4_2 = L4_2.sale_day
      L5_2 = L4_2
      L4_2 = L4_2.get_info
      L7_2 = L3_2
      L6_2 = L3_2.server_time
      L6_2, L7_2 = L6_2(L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = L4_2.active
      if not L5_2 then
        L5_2 = false
        return L5_2
      end
    end
  end
  L3_2 = A0_2.window
  if L3_2 then
    L3_2 = A0_2.window
    L3_2 = L3_2 == A2_2
  end
  return L3_2
end

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = {}
  L2_2 = A0_2.elements
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.elements
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.id
      L1_2[L7_2] = L6_2
    end
  end
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L6_1.donate
  L4_2 = L4_2.by_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L1_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.donate
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2
    L8_2 = L8_2.state
    L10_2 = L2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L35_1
    L11_2 = L7_2
    L12_2 = L8_2
    L13_2 = A0_2.name
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L10_2 = L21_1.get_id
      L11_2 = L7_2
      L10_2 = L10_2(L11_2)
      L11_2 = L1_2[L10_2]
      if not L11_2 then
        L12_2 = L7_2.type
        L13_2 = L7_1.donate_type
        L13_2 = L13_2.subscribe
        if L12_2 == L13_2 then
          L12_2 = L22_1
          L13_2 = L7_2
          L14_2 = L8_2
          L15_2 = L9_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L11_2 = L12_2
        else
          L12_2 = L7_2.type
          L13_2 = L7_1.donate_type
          L13_2 = L13_2.energy_subscribe
          if L12_2 == L13_2 then
            L12_2 = L23_1
            L13_2 = L7_2
            L14_2 = L8_2
            L15_2 = L9_2
            L12_2 = L12_2(L13_2, L14_2, L15_2)
            L11_2 = L12_2
          else
            L12_2 = L7_2.type
            L13_2 = L7_1.donate_type
            L13_2 = L13_2.legend_subscribe
            if L12_2 == L13_2 then
              L12_2 = L24_1
              L13_2 = L7_2
              L14_2 = L8_2
              L15_2 = L9_2
              L12_2 = L12_2(L13_2, L14_2, L15_2)
              L11_2 = L12_2
            else
              L12_2 = L7_2.type
              L13_2 = L7_1.donate_type
              L13_2 = L13_2.autoprolongation_subscribe
              if L12_2 == L13_2 then
                L12_2 = L25_1
                L13_2 = L7_2
                L14_2 = L8_2
                L15_2 = L9_2
                L12_2 = L12_2(L13_2, L14_2, L15_2)
                L11_2 = L12_2
              else
                L12_2 = L7_2.type
                L13_2 = L7_1.donate_type
                L13_2 = L13_2.sale_day
                if L12_2 == L13_2 then
                  L12_2 = L30_1
                  L13_2 = L7_2
                  L14_2 = L8_2
                  L12_2 = L12_2(L13_2, L14_2)
                  L11_2 = L12_2
                else
                  L12_2 = L21_1
                  L13_2 = L7_2
                  L14_2 = L8_2
                  L12_2 = L12_2(L13_2, L14_2)
                  L11_2 = L12_2
                end
              end
            end
          end
        end
      end
      L13_2 = L11_2
      L12_2 = L11_2.update_data
      L14_2 = L1_1.instance
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
      L1_2[L10_2] = nil
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.elements
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L3_2 = false
  L4_2 = nil
  L5_2 = L6_1
  L6_2 = L5_2
  L5_2 = L5_2.is_monthly_avaliable
  L7_2 = L1_1.instance
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = pairs
    L6_2 = L1_1.instance
    L6_2 = L6_2.ds
    L6_2 = L6_2.pair_chests
    L7_2 = L6_2
    L6_2 = L6_2.chest_ids
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L6_2(L7_2)
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L6_1.pair_chests
      L10_2 = L10_2.by_id
      L4_2 = L10_2[L9_2]
      L10_2 = L26_1.get_id
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L11_2 = L1_2[L10_2]
      if not L11_2 then
        L12_2 = L27_1.get_id
        L13_2 = L4_2
        L12_2 = L12_2(L13_2)
        L10_2 = L12_2
        L11_2 = L1_2[L10_2]
      end
      L12_2 = L1_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.pair_chests
      L12_2 = L12_2[L9_2]
      L14_2 = L12_2
      L13_2 = L12_2.is_available_to_get_now
      L15_2 = L2_2
      L13_2, L14_2 = L13_2(L14_2, L15_2)
      L16_2 = L12_2
      L15_2 = L12_2.is_free
      L15_2 = L15_2(L16_2)
      L16_2 = L15_2 or L16_2
      L16_2 = L15_2 and not L13_2 and (L14_2 == "count" or L14_2 == "previous_not_opened")
      if not L11_2 or L16_2 then
        if L16_2 then
          L17_2 = ipairs
          L18_2 = L6_1.pair_chests
          L18_2 = L18_2.by_id_sorted
          L17_2, L18_2, L19_2 = L17_2(L18_2)
          for L20_2, L21_2 in L17_2, L18_2, L19_2 do
            L22_2 = L21_2.type
            if L22_2 == "month_bonus" then
              L22_2 = L27_1
              L23_2 = L21_2
              L22_2 = L22_2(L23_2)
              L11_2 = L22_2
              A0_2.bonus_cell_month = L11_2
            end
          end
        end
        if not L11_2 then
          L17_2 = L26_1
          L18_2 = L4_2
          L17_2 = L17_2(L18_2)
          L11_2 = L17_2
        end
      end
      L18_2 = L11_2
      L17_2 = L11_2.update_data
      L19_2 = L1_1.instance
      L20_2 = L2_2
      L17_2(L18_2, L19_2, L20_2)
      if not L3_2 then
        L3_2 = L11_2.available
      end
      L1_2[L10_2] = nil
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A0_2.elements
      L19_2 = L11_2
      L17_2(L18_2, L19_2)
    end
  else
    L5_2 = A0_2.has_monthly_offer
    if L5_2 then
      L5_2 = pairs
      L6_2 = L1_1.instance
      L6_2 = L6_2.ds
      L6_2 = L6_2.pair_chests
      L7_2 = L6_2
      L6_2 = L6_2.chest_ids
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L6_2(L7_2)
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L6_1.pair_chests
        L10_2 = L10_2.by_id
        L4_2 = L10_2[L9_2]
        L10_2 = L26_1.get_id
        L11_2 = L4_2
        L10_2 = L10_2(L11_2)
        L11_2 = L1_2[L10_2]
        if L11_2 then
          L12_2 = L11_2.root
          L12_2.visible = false
        end
      end
      L5_2 = "div_"
      L6_2 = L7_1.donate_type
      L6_2 = L6_2.month
      L5_2 = L5_2 .. L6_2
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "item_list"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
  end
  A0_2.has_monthly_offer = L3_2
  L5_2 = false
  L6_2 = L6_1.settings
  L6_2 = L6_2.enable_weekly_hero_offer
  if L6_2 then
    L6_2 = L1_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.weekly_hero
    L7_2 = L6_2
    L6_2 = L6_2.is_bulk_reward_available
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
    L6_2 = pairs
    L7_2 = L6_1.pair_chests
    L7_2 = L7_2.by_id
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      if L11_2 == "weekly_hero" then
        L11_2 = L29_1.get_id
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L12_2 = L1_2[L11_2]
        if not L12_2 then
          L13_2 = L29_1
          L14_2 = L10_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
        end
        L14_2 = L12_2
        L13_2 = L12_2.update_data
        L15_2 = L1_1.instance
        L16_2 = L2_2
        L13_2(L14_2, L15_2, L16_2)
        if not L5_2 then
          L5_2 = L12_2.available
        end
        L1_2[L11_2] = nil
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.elements
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L6_2 = pairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.destroy
    L11_2(L12_2)
  end
  L6_2 = {}
  L7_2 = type
  L8_2 = A0_2._one_of_monthly_available
  L7_2 = L7_2(L8_2)
  if L7_2 == "nil" then
    A0_2._one_of_monthly_available = L3_2
  end
  L7_2 = type
  L8_2 = A0_2._one_of_weekly_available
  L7_2 = L7_2(L8_2)
  if L7_2 == "nil" then
    A0_2._one_of_weekly_available = L5_2
  end
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.special
  L6_2[L7_2] = 0
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.pack
  L6_2[L7_2] = 10
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.onetime
  L6_2[L7_2] = 10
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.month
  L8_2 = A0_2._one_of_monthly_available
  if L8_2 then
    L8_2 = 20
    if L8_2 then
      goto lbl_334
    end
  end
  L8_2 = 5
  ::lbl_334::
  L6_2[L7_2] = L8_2
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.weekly_hero
  L8_2 = A0_2._one_of_weekly_available
  if L8_2 then
    L8_2 = 25
    if L8_2 then
      goto lbl_344
    end
  end
  L8_2 = 7
  ::lbl_344::
  L6_2[L7_2] = L8_2
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.legend_subscribe
  L6_2[L7_2] = 27
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.energy_subscribe
  L6_2[L7_2] = 28
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.subscribe
  L6_2[L7_2] = 30
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.newbie
  L6_2[L7_2] = 40
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.autoprolongation_subscribe
  L6_2[L7_2] = 10
  L7_2 = L7_1.donate_type
  L7_2 = L7_2.sale_day
  L6_2[L7_2] = 50
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = A0_2.elements
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.get_donate_type
    L2_3 = L2_3(L3_3)
    L2_3 = L6_2[L2_3]
    L4_3 = A1_3
    L3_3 = A1_3.get_donate_type
    L3_3 = L3_3(L4_3)
    L3_3 = L6_2[L3_3]
    if L2_3 == L3_3 then
      L5_3 = A0_3
      L4_3 = A0_3.get_sort_order
      L4_3 = L4_3(L5_3)
      L6_3 = A1_3
      L5_3 = A1_3.get_sort_order
      L5_3 = L5_3(L6_3)
      L6_3 = L4_3 < L5_3
      return L6_3
    else
      L4_3 = L2_3 > L3_3
      return L4_3
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = A0_2.elements
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L11_2.idx = L10_2
  end
end

L34_1.fill_data = L36_1

function L36_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L34_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L1_2 = false
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.update
    L11_2 = L2_2
    L12_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L1_2 = true
    end
  end
  L4_2 = A0_2.has_monthly_offer
  if L4_2 then
    L4_2 = L1_1.instance
    L4_2 = L4_2.ds
    L4_2 = L4_2.pair_chests
    L5_2 = L4_2
    L4_2 = L4_2.need_generate
    L6_2 = L1_1.instance
    L7_2 = L1_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.server_time
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.regenerate_monthly_chests
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.fill_data
      L4_2(L5_2)
      L1_2 = true
    else
      L4_2 = L6_1
      L5_2 = L4_2
      L4_2 = L4_2.is_monthly_avaliable
      L6_2 = L2_2
      L7_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.fill_data
        L4_2(L5_2)
        L1_2 = true
      end
    end
  end
  if L1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_items
    L4_2(L5_2)
  end
  L4_2 = A0_2._newbie_cell
  if L4_2 then
    L4_2 = A0_2._newbie_cell
    L5_2 = L4_2
    L4_2 = L4_2.update
    L4_2(L5_2)
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "month_timer"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L1_1.instance
    L5_2 = L5_2.ds
    L5_2 = L5_2.pair_chests
    L6_2 = L5_2
    L5_2 = L5_2.time_for_next_month
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if 0 < L5_2 then
      L6_2 = "#0fe7ff"
      L7_2 = L17_1.timediff_tostring
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L6_2 = L6_2 .. L7_2
      L4_2.caption = L6_2
    else
      L6_2 = TRSTR
      L6_2 = L6_2["vip_shop.month.timer"]
      L4_2.caption = L6_2
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "weekly_hero_timer"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L1_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.weekly_hero
    L7_2 = L6_2
    L6_2 = L6_2.next_generate_at
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 - L3_2
    if 0 < L6_2 then
      L7_2 = "#0fe7ff"
      L8_2 = L17_1.timediff_tostring
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 .. L8_2
      L5_2.caption = L7_2
    else
      L7_2 = TRSTR
      L7_2 = L7_2["vip_shop.weekly_hero.timer"]
      L5_2.caption = L7_2
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "sale_day_timer"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L1_1.instance
    L8_2 = L7_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2.sale_day
    L9_2 = L8_2
    L8_2 = L8_2.get_info
    L11_2 = L7_2
    L10_2 = L7_2.server_time
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = L8_2.active
    if L9_2 then
      L9_2 = L8_2.end_at
      L9_2 = L9_2 - L3_2
      L10_2 = "#0fe7ff"
      L11_2 = L17_1.timediff_tostring
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L6_2.caption = L10_2
    else
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "div_"
      L12_2 = L7_1.donate_type
      L12_2 = L12_2.sale_day
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = MyGUI
        L10_2 = L10_2.Gui
        L10_2 = L10_2.getInstancePtr
        L10_2 = L10_2()
        L11_2 = L10_2
        L10_2 = L10_2.destroyWidget
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "jane_cell"
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = MyGUI
        L11_2 = L11_2.Gui
        L11_2 = L11_2.getInstancePtr
        L11_2 = L11_2()
        L12_2 = L11_2
        L11_2 = L11_2.destroyWidget
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
      L12_2 = A0_2
      L11_2 = A0_2.fill_data
      L11_2(L12_2)
      L12_2 = A0_2
      L11_2 = A0_2.fill_items
      L11_2(L12_2)
    end
  end
  L7_2 = A0_2._vip_champion_panel
  L8_2 = L7_2
  L7_2 = L7_2.update
  L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = A0_2._week_of_gifts_panel
  L8_2 = L7_2
  L7_2 = L7_2.update
  L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = A0_2
  L7_2 = A0_2.update_week_of_gifts_layout
  L7_2(L8_2)
end

L34_1.update = L36_1

function L36_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L3_2.layout = A1_2
  A0_2._newbie_cell = L3_2
  L3_2 = L6_1.newbie_offer
  L3_2 = L3_2.by_id
  L3_2 = L3_2[1]
  L3_2 = L3_2.rewards
  L3_2 = L3_2.by_day_sorted
  L4_2 = nil
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L7_1.newbie_offer_reward
    L12_2 = L12_2.chest
    if L11_2 == L12_2 then
      L4_2 = L10_2.subtype
    else
      L11_2 = L10_2.type
      L12_2 = L7_1.newbie_offer_reward
      L12_2 = L12_2.resource
      if L11_2 == L12_2 then
        L5_2 = L10_2.subtype
      end
    end
  end
  L6_2 = L15_1.fill_layout
  L7_2 = A0_2._newbie_cell
  L7_2 = L7_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "quantum_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L6_1.units
  L9_2 = L9_2.by_id
  L10_2 = A2_2.unit_id
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.soul_stone_id
  L8_2.id = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._newbie_cell
  L6_2 = L6_2.layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "resource_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._newbie_cell
  L7_2 = L7_2.layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.frame_color = "#969696"
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetImage
  L10_2 = "gamedata/art/coins_heaps/"
  L11_2 = L5_2
  L12_2 = ".jpg"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.image = L8_2
  L7_2.frame_color = "#969696"
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetImage
  L10_2 = "gamedata/art/quests_icons/icon_chest_"
  L11_2 = L4_2
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L8_2 = A0_2._newbie_cell
  L8_2 = L8_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "timer"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L17_1.timediff_tostring
  L10_2 = A2_2.end_at
  L11_2 = L1_1.instance
  L12_2 = L11_2
  L11_2 = L11_2.server_time
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 - L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = A0_2._newbie_cell
  L8_2 = L8_2.layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "go_to"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.newbie_offer.subscriptions_window"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = A0_2
  L9_2 = A0_2._newbie_cell
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = L3_1.newbie_offer
    L2_3 = L1_3
    L1_3 = L1_3.get
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3.active
    if L2_3 then
      L2_3 = A0_3.layout
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "timer"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L17_1.timediff_tostring
      L4_3 = L1_3.end_at
      L5_3 = L1_1.instance
      L6_3 = L5_3
      L5_3 = L5_3.server_time
      L5_3 = L5_3(L6_3)
      L4_3 = L4_3 - L5_3
      L3_3 = L3_3(L4_3)
      L2_3.caption = L3_3
    else
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_items
      L2_3(L3_3)
    end
  end
  
  L9_2.update = L10_2
end

L34_1.fill_newbie_offer = L36_1

function L36_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L5_2 = A2_2
  L4_2 = A2_2.get_sale_def
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "weekly_hero_timer_clock"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = 4
  L7_2 = 18
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "weekly_hero_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = 22
  L8_2 = 20
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "text"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.setProperty
    L9_2 = "FontName"
    L10_2 = "ng_main_10_ol"
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L6_2
    L7_2 = L6_2.setProperty
    L9_2 = "TextAlign"
    L10_2 = "Left VCenter"
    L7_2(L8_2, L9_2, L10_2)
    L6_2.needMouse = false
    L6_2.inheritsPick = true
  end
  L7_2 = A3_2.bulk_reward_icon_anims
  if not L7_2 then
    L7_2 = {}
    A3_2.bulk_reward_icon_anims = L7_2
  end
  L7_2 = A3_2.bulk_reward_widgets
  if not L7_2 then
    L7_2 = {}
    A3_2.bulk_reward_widgets = L7_2
  end
  L8_2 = A2_2
  L7_2 = A2_2.get_bulk_params
  L9_2 = L1_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
  L8_2 = A3_2.bulk_progress_w
  if not L8_2 then
    L9_2 = MyGUI
    L9_2 = L9_2.LayoutManager
    L9_2 = L9_2.getInstancePtr
    L9_2 = L9_2()
    L10_2 = L9_2
    L9_2 = L9_2.loadLayout
    L11_2 = "ui/vip_shop/vip_shop_weekly_bulk_bonus.layout"
    L12_2 = ""
    L13_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L8_2 = L9_2[1]
    A3_2.bulk_progress_w = L8_2
    L9_2 = L11_1
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/common/notification_popup2.layout"
    L13_2 = ""
    L14_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = {}
    L11_2.resizable = true
    L9_2 = L9_2(L10_2, L11_2)
    A3_2.popup = L9_2
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = L7_2.reward_buys
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = "count"
      L16_2 = L13_2
      L15_2 = L15_2 .. L16_2
      L16_2 = L14_2.buy_count
      L9_2[L15_2] = L16_2
    end
    L11_2 = L8_2
    L10_2 = L8_2.eventMouseButtonClick
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = A3_2.bulk_reward_enabled
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_weekly_get_bulk_reward_click
        L0_3(L1_3)
      else
        L0_3 = A3_2.popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = L8_2
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "progress"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = {}
        L4_3 = L0_1.format
        L5_3 = TRSTR
        L5_3 = L5_3["artifact_action_hero_packs.bonus_reward_desc"]
        L6_3 = L9_2
        L4_3 = L4_3(L5_3, L6_3)
        L3_3.description = L4_3
        L0_3(L1_3, L2_3, L3_3)
      end
    end
    
    L10_2(L11_2, L12_2)
  end
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "progress"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "taken_1"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A2_2
  L11_2 = A2_2.is_bulk_reward_available
  L11_2 = L11_2(L12_2)
  A3_2.bulk_reward_enabled = L11_2
  L11_2 = A0_2.fill_bulk_reward_items
  L12_2 = L7_2.is_quant
  if L12_2 then
    L11_2 = A0_2.fill_bulk_reward_quanta
  end
  L12_2 = 285
  if not L10_2 then
    L13_2 = math
    L13_2 = L13_2.floor
    L14_2 = L7_2.total_buys
    L14_2 = L12_2 / L14_2
    L13_2 = L13_2(L14_2)
    L14_2 = L7_2.total_buys
    L12_2 = L13_2 * L14_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntSize
    L15_2 = L12_2
    L16_2 = 14
    L14_2 = L14_2(L15_2, L16_2)
    L9_2.size = L14_2
    L15_2 = L9_2
    L14_2 = L9_2.destroyAllChilds
    L14_2(L15_2)
    L14_2 = 1
    L15_2 = L7_2.total_buys
    L16_2 = 1
    for L17_2 = L14_2, L15_2, L16_2 do
      L19_2 = L9_2
      L18_2 = L9_2.createWidget
      L20_2 = "Widget"
      L21_2 = "nx_common_progress_tile"
      L22_2 = MyGUI
      L22_2 = L22_2.IntCoord
      L23_2 = L17_2 - 1
      L23_2 = L13_2 * L23_2
      L24_2 = 0
      L25_2 = L13_2 + 1
      L26_2 = 14
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L23_2 = MyGUI
      L23_2 = L23_2.Align
      L23_2 = L23_2()
      L24_2 = "taken_"
      L25_2 = L17_2
      L24_2 = L24_2 .. L25_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L18_2.needMouse = false
      L18_2.inheritsPick = true
      L18_2.enabled = false
    end
  end
  L14_2 = L8_2
  L13_2 = L8_2.findWidget
  L15_2 = "bulk_reward_panel"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L8_2
  L14_2 = L8_2.findWidget
  L16_2 = "bulk_notification"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L13_2
  L15_2 = L13_2.destroyAllChilds
  L15_2(L16_2)
  if L14_2 then
    L14_2.visible = false
  end
  L15_2 = ipairs
  L16_2 = L7_2.reward_buys
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L19_2.buy_count
    L21_2 = L7_2.current_buys
    L20_2 = L20_2 <= L21_2
    L21_2 = L7_2.taken_count
    L22_2 = L19_2.buy_count
    L21_2 = L21_2 >= L22_2
    L22_2 = A3_2.bulk_reward_widgets
    L23_2 = L19_2.buy_count
    L24_2 = L11_2
    L25_2 = A0_2
    L26_2 = L13_2
    L27_2 = L19_2
    L28_2 = MyGUI
    L28_2 = L28_2.IntPoint
    L29_2 = math
    L29_2 = L29_2.floor
    L30_2 = L19_2.buy_count
    L30_2 = L12_2 * L30_2
    L31_2 = L7_2.total_buys
    L30_2 = L30_2 / L31_2
    L29_2 = L29_2(L30_2)
    L29_2 = L29_2 - 25
    L30_2 = 0
    L28_2 = L28_2(L29_2, L30_2)
    L29_2 = L21_2
    L30_2 = L20_2
    L31_2 = A3_2
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    L22_2[L23_2] = L24_2
    if L14_2 then
      L23_2 = L8_2
      L22_2 = L8_2.findWidget
      L24_2 = "bulk_notification"
      L22_2 = L22_2(L23_2, L24_2)
      L22_2 = L22_2.visible
      L22_2 = L20_2 or L22_2
      if not L22_2 and L20_2 then
        L22_2 = not L21_2
      end
      L14_2.visible = L22_2
    end
  end
  L15_2 = 1
  L16_2 = L7_2.current_buys
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L20_2 = L9_2
    L19_2 = L9_2.findWidget
    L21_2 = "taken_"
    L22_2 = L18_2
    L21_2 = L21_2 .. L22_2
    L19_2 = L19_2(L20_2, L21_2)
    L19_2.enabled = true
    L19_2.needMouse = false
    L19_2.inheritsPick = true
  end
  L15_2 = true
  return L15_2
end

L34_1.fill_weekly_offer = L36_1

function L36_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "jane_cell"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/vip_shop/sale_day_jane_cell.layout"
    L8_2 = ""
    L9_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L4_2 = L5_2[1]
  end
  L4_2.position = A3_2
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "jane"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetImage
  L8_2 = "gamedata/art/actions/sale_day_jane.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  return L4_2
end

L34_1.fill_sale_day = L36_1

function L36_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/actions/artifact_hero_cell.layout"
  L10_2 = ""
  L11_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L7_2.position = A3_2
  L8_2 = L15_1.fill_layout
  L9_2 = L7_2
  L10_2 = A2_2.items
  L10_2 = L10_2[1]
  L11_2 = A4_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "already_got"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = A4_2
  L8_2 = A5_2 or L8_2
  if A5_2 then
    L8_2 = not A4_2
  end
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "notification"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  if L8_2 then
    L9_2 = A6_2.bulk_reward_icon_anims
    L10_2 = L31_1.pulse_widget
    L12_2 = L7_2
    L11_2 = L7_2.findWidget
    L13_2 = "item_container"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = nil
    L13_2 = 1.1
    L14_2 = 2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L9_2[A2_2] = L10_2
  else
    L9_2 = A6_2.bulk_reward_icon_anims
    L9_2 = L9_2[A2_2]
    if L9_2 then
      L9_2 = A6_2.bulk_reward_icon_anims
      L9_2 = L9_2[A2_2]
      L10_2 = L9_2
      L9_2 = L9_2.Stop
      L9_2(L10_2)
      L9_2 = A6_2.bulk_reward_icon_anims
      L9_2[A2_2] = nil
    end
  end
  L7_2.needMouse = false
  L7_2.inheritsPick = true
  return L7_2
end

L34_1.fill_bulk_reward_quanta = L36_1

function L36_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L7_2 = A2_2.items
  L7_2 = #L7_2
  L8_2 = 11
  L9_2 = 19
  L10_2 = 0
  L11_2 = MyGUI
  L11_2 = L11_2.LayoutManager
  L11_2 = L11_2.getInstancePtr
  L11_2 = L11_2()
  L12_2 = L11_2
  L11_2 = L11_2.loadLayout
  L13_2 = "ui/actions/hero_packs_bonus_cell.layout"
  L14_2 = ""
  L15_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L11_2 = L11_2[1]
  L11_2.position = A3_2
  L12_2 = A5_2 or L12_2
  if A5_2 then
    L12_2 = not A4_2
  end
  if L7_2 <= 2 then
    L14_2 = L11_2
    L13_2 = L11_2.findWidget
    L15_2 = "items_container"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.position = L14_2
  end
  L13_2 = ipairs
  L14_2 = A2_2.items
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = L11_2
    L18_2 = L11_2.findWidget
    L20_2 = "items_container"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L18_2
    L18_2 = L18_2.createWidget
    L20_2 = "ItemWidget"
    L21_2 = "nx_item_29x27_text"
    L22_2 = MyGUI
    L22_2 = L22_2.IntCoord
    L23_2 = L10_2 % 2
    L23_2 = L9_2 * L23_2
    L24_2 = L8_2 * L10_2
    L25_2 = 29
    L26_2 = 27
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
    L23_2 = MyGUI
    L23_2 = L23_2.Align
    L23_2 = L23_2()
    L24_2 = ""
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L19_2 = L1_1.instance
    L19_2 = L19_2.available
    L20_2 = L19_2
    L19_2 = L19_2.is_reward_will_usable
    L21_2 = L17_2
    L19_2 = L19_2(L20_2, L21_2)
    if A4_2 then
      L19_2 = false
    end
    L20_2 = L15_1.fill_layout
    L21_2 = L18_2
    L22_2 = {}
    L23_2 = L17_2.id
    L22_2.id = L23_2
    L23_2 = L17_2.type
    L22_2.type = L23_2
    L23_2 = L17_2.amount
    L22_2.amount = L23_2
    L22_2.notification = L19_2
    L22_2.always_show_amount = true
    L23_2 = A4_2
    L20_2(L21_2, L22_2, L23_2)
    L20_2 = A6_2.bulk_reward_enabled
    L20_2 = not L20_2
    L18_2.needMouse = L20_2
    L20_2 = A6_2.bulk_reward_enabled
    L18_2.inheritsPick = L20_2
    L20_2 = A6_2.bulk_reward_enabled
    if not L20_2 and not A4_2 then
      L21_2 = L18_2
      L20_2 = L18_2.eventMouseButtonClick
      
      function L22_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_item_popup
        L3_3 = A0_3
        L4_3 = L17_2.id
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L20_2(L21_2, L22_2)
    end
    L10_2 = L10_2 + 1
  end
  if L12_2 then
    L13_2 = A6_2.bulk_reward_icon_anims
    L14_2 = L31_1.pulse_widget
    L16_2 = L11_2
    L15_2 = L11_2.findWidget
    L17_2 = "items_container"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = nil
    L17_2 = 1.1
    L18_2 = 2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L13_2[A2_2] = L14_2
  else
    L13_2 = A6_2.bulk_reward_icon_anims
    L13_2 = L13_2[A2_2]
    if L13_2 then
      L13_2 = A6_2.bulk_reward_icon_anims
      L13_2 = L13_2[A2_2]
      L14_2 = L13_2
      L13_2 = L13_2.Stop
      L13_2(L14_2)
      L13_2 = A6_2.bulk_reward_icon_anims
      L13_2[A2_2] = nil
    end
  end
  L14_2 = L11_2
  L13_2 = L11_2.findWidget
  L15_2 = "already_got"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = A4_2
  L14_2 = L11_2
  L13_2 = L11_2.setUserString
  L15_2 = "drop_to"
  L16_2 = "items"
  L13_2(L14_2, L15_2, L16_2)
  return L11_2
end

L34_1.fill_bulk_reward_items = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_bulk_reward
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.weekly_hero
  L4_2 = A0_2.weekly_params
  L1_2(L2_2, L3_2, L4_2)
end

L34_1.on_weekly_get_bulk_reward_click = L36_1

function L36_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A2_2.bulk_reward_enabled
  if not L3_2 then
    return
  end
  A2_2.bulk_reward_enabled = false
  L4_2 = A1_2
  L3_2 = A1_2.is_bulk_reward_available
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_next_reward_index
  L3_2 = L3_2(L4_2)
  L4_2 = L8_1.weekly_hero_get_bulk_reward
  L5_2 = {}
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = "wekly_hero_bonus"
  L9_2 = A1_2
  L8_2 = A1_2.get_name
  L8_2 = L8_2(L9_2)
  L6_2.k1 = L8_2
  L6_2.k2 = L3_2
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_vip_level
  L8_2 = L8_2(L9_2)
  L6_2.k3 = L8_2
  L6_2[1] = L7_2
  L7_2 = L2_1.stat_rewards
  L8_2 = L4_2.rewards
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.free
  L7_2(L8_2)
  L7_2 = A2_2.bulk_reward_widgets
  L7_2 = L7_2[L3_2]
  if L7_2 then
    L8_2 = A2_2.bulk_reward_icon_anims
    L8_2 = L8_2[L3_2]
    if L8_2 then
      L8_2 = A2_2.bulk_reward_icon_anims
      L8_2 = L8_2[L3_2]
      L9_2 = L8_2
      L8_2 = L8_2.Stop
      L8_2(L9_2)
      L8_2 = A2_2.bulk_reward_icon_anims
      L8_2[L3_2] = nil
    end
    L8_2 = L14_1.drop_widget
    L9_2 = L7_2
    L10_2 = A0_2
    L8_2(L9_2, L10_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.fill_data
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.fill_items
  L8_2(L9_2)
end

L34_1.get_bulk_reward = L36_1

function L36_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "text"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.createWidget
    L5_2 = "TextWidget"
    L6_2 = "nx_label_h2"
    L7_2 = MyGUI
    L7_2 = L7_2.IntCoord
    L8_2 = 4
    L9_2 = 0
    L10_2 = A1_2.width
    L10_2 = L10_2 - 8
    L11_2 = A1_2.height
    L11_2 = L11_2 - 2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = MyGUI
    L8_2 = L8_2.Align
    L8_2 = L8_2()
    L9_2 = "text"
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L17_1.timestamp_to_time
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.tz
  L6_2 = L4_2 + L6_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.month
  L6_2 = L7_1.donate_type
  L6_2 = L6_2.onetime
  if A2_2 == L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2.gems
    L3_2.caption = L6_2
  else
    L6_2 = L7_1.donate_type
    L6_2 = L6_2.pack
    if A2_2 == L6_2 then
      L6_2 = TRSTR
      L6_2 = L6_2.gems
      L3_2.caption = L6_2
    else
      L6_2 = L7_1.donate_type
      L6_2 = L6_2.subscribe
      if A2_2 == L6_2 then
        L6_2 = TRSTR
        L6_2 = L6_2["vip_shop.subscriptions"]
        L3_2.caption = L6_2
      else
        L6_2 = L7_1.donate_type
        L6_2 = L6_2.month
        if A2_2 == L6_2 then
          L6_2 = A0_2.root
          L7_2 = L6_2
          L6_2 = L6_2.findWidget
          L8_2 = "month_timer_clock"
          L6_2 = L6_2(L7_2, L8_2)
          if not L6_2 then
            L7_2 = A1_2
            L6_2 = A1_2.createWidget
            L8_2 = "ImageWidget"
            L9_2 = "ng_common_image_keep_aspect_centered"
            L10_2 = MyGUI
            L10_2 = L10_2.IntCoord
            L11_2 = 2
            L12_2 = 2
            L13_2 = 16
            L14_2 = 16
            L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
            L11_2 = MyGUI
            L11_2 = L11_2.Align
            L11_2 = L11_2()
            L12_2 = "month_timer_clock"
            L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L8_2 = A1_2
            L7_2 = A1_2.createWidget
            L9_2 = "TextBox"
            L10_2 = "nx_label_h2"
            L11_2 = MyGUI
            L11_2 = L11_2.IntCoord
            L12_2 = 20
            L13_2 = 4
            L14_2 = 40
            L15_2 = 12
            L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
            L12_2 = MyGUI
            L12_2 = L12_2.Align
            L12_2 = L12_2()
            L13_2 = "month_timer"
            L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
            L7_2 = images
            L7_2 = L7_2.icons
            L7_2 = L7_2.clock_battle_icon
            L6_2.image = L7_2
          end
          L6_2 = L0_1.format
          L7_2 = {}
          L8_2 = TRSTR
          L8_2 = L8_2["vip_shop.pairs"]
          L9_2 = TRSTR
          L10_2 = "common.month."
          L11_2 = tostring
          L12_2 = L5_2
          L11_2 = L11_2(L12_2)
          L10_2 = L10_2 .. L11_2
          L9_2 = L9_2[L10_2]
          L7_2.month = L9_2
          L7_2[1] = L8_2
          L6_2 = L6_2(L7_2)
          L3_2.caption = L6_2
        else
          L6_2 = L7_1.donate_type
          L6_2 = L6_2.weekly_hero
          if A2_2 == L6_2 then
            L6_2 = A0_2.root
            L7_2 = L6_2
            L6_2 = L6_2.findWidget
            L8_2 = "weekly_hero_timer_clock"
            L6_2 = L6_2(L7_2, L8_2)
            if not L6_2 then
              L7_2 = A1_2
              L6_2 = A1_2.createWidget
              L8_2 = "ImageWidget"
              L9_2 = "ng_common_image_keep_aspect_centered"
              L10_2 = MyGUI
              L10_2 = L10_2.IntCoord
              L11_2 = 2
              L12_2 = 2
              L13_2 = 16
              L14_2 = 16
              L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
              L11_2 = MyGUI
              L11_2 = L11_2.Align
              L11_2 = L11_2()
              L12_2 = "weekly_hero_timer_clock"
              L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
              L8_2 = A1_2
              L7_2 = A1_2.createWidget
              L9_2 = "TextBox"
              L10_2 = "nx_label_h2"
              L11_2 = MyGUI
              L11_2 = L11_2.IntCoord
              L12_2 = 20
              L13_2 = 4
              L14_2 = 40
              L15_2 = 12
              L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
              L12_2 = MyGUI
              L12_2 = L12_2.Align
              L12_2 = L12_2()
              L13_2 = "weekly_hero_timer"
              L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
              L7_2 = images
              L7_2 = L7_2.icons
              L7_2 = L7_2.clock_battle_icon
              L6_2.image = L7_2
            end
            L6_2 = L0_1.format
            L7_2 = {}
            L8_2 = TRSTR
            L8_2 = L8_2["vip_shop.weekly_pairs"]
            L7_2[1] = L8_2
            L6_2 = L6_2(L7_2)
            L3_2.caption = L6_2
          else
            L6_2 = L7_1.donate_type
            L6_2 = L6_2.sale_day
            if A2_2 == L6_2 then
              L6_2 = A0_2.root
              L7_2 = L6_2
              L6_2 = L6_2.findWidget
              L8_2 = "sale_day_timer_clock"
              L6_2 = L6_2(L7_2, L8_2)
              if not L6_2 then
                L7_2 = A1_2
                L6_2 = A1_2.createWidget
                L8_2 = "ImageWidget"
                L9_2 = "ng_common_image_keep_aspect_centered"
                L10_2 = MyGUI
                L10_2 = L10_2.IntCoord
                L11_2 = 2
                L12_2 = 2
                L13_2 = 16
                L14_2 = 16
                L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
                L11_2 = MyGUI
                L11_2 = L11_2.Align
                L11_2 = L11_2()
                L12_2 = "sale_day_timer_clock"
                L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
                L8_2 = A1_2
                L7_2 = A1_2.createWidget
                L9_2 = "TextBox"
                L10_2 = "nx_label_h2"
                L11_2 = MyGUI
                L11_2 = L11_2.IntCoord
                L12_2 = 20
                L13_2 = 4
                L14_2 = 40
                L15_2 = 12
                L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
                L12_2 = MyGUI
                L12_2 = L12_2.Align
                L12_2 = L12_2()
                L13_2 = "sale_day_timer"
                L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
                L7_2 = images
                L7_2 = L7_2.icons
                L7_2 = L7_2.clock_battle_icon
                L6_2.image = L7_2
              end
              L6_2 = TRSTR
              L6_2 = L6_2["vip_shop.sale_day"]
              L3_2.caption = L6_2
            end
          end
        end
      end
    end
  end
end

L34_1.fill_category = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.on_mouse_clicked
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L34_1.on_item_mouse_clicked = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.elements
  L2_2 = #L2_2
  L2_2 = L2_2 == 0
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = A0_2._items_start_y
  if not L3_2 then
    L3_2 = 4
  end
  L4_2 = 4
  L5_2 = 2
  L6_2 = 2
  L7_2 = 20
  L8_2 = 4
  L9_2 = nil
  L10_2 = {}
  L10_2.x = L2_2
  L10_2.y = L3_2
  L11_2 = c_item_height
  L12_2 = 0
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = L10_2.x
    L1_3 = L2_2
    if L0_3 ~= L1_3 then
      L0_3 = L2_2
      L10_2.x = L0_3
      L0_3 = L10_2.y
      L1_3 = L11_2
      L0_3 = L0_3 + L1_3
      L1_3 = L5_2
      L0_3 = L0_3 + L1_3
      L10_2.y = L0_3
      L0_3 = 0
      L12_2 = L0_3
    end
  end
  
  L14_2 = L3_1.newbie_offer
  L15_2 = L14_2
  L14_2 = L14_2.get
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2.active
  if L15_2 then
    L15_2 = A0_2._newbie_cell
    if L15_2 then
      L15_2 = A0_2._newbie_cell
      L15_2 = L15_2.layout
      if L15_2 then
        goto lbl_56
      end
    end
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = "ui/newbie_offer/vip_shop_panel.layout"
    L18_2 = ""
    L19_2 = L1_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    ::lbl_56::
    L16_2 = {}
    L17_2 = L10_2.x
    L18_2 = L10_2.y
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.position = L16_2
    L17_2 = A0_2
    L16_2 = A0_2.fill_newbie_offer
    L18_2 = L15_2
    L19_2 = L14_2
    L16_2(L17_2, L18_2, L19_2)
    L11_2 = L15_2.height
    L16_2 = L10_2.x
    L17_2 = L15_2.width
    L16_2 = L16_2 + L17_2
    L10_2.x = L16_2
    L16_2 = L13_2
    L16_2()
  else
    L15_2 = A0_2._newbie_cell
    if L15_2 then
      L15_2 = A0_2._newbie_cell
      L15_2 = L15_2.layout
      if L15_2 then
        L15_2 = MyGUI
        L15_2 = L15_2.Gui
        L15_2 = L15_2.getInstancePtr
        L15_2 = L15_2()
        L16_2 = L15_2
        L15_2 = L15_2.destroyWidget
        L17_2 = A0_2._newbie_cell
        L17_2 = L17_2.layout
        L15_2(L16_2, L17_2)
        A0_2._newbie_cell = nil
      end
    end
  end
  L15_2 = ipairs
  L16_2 = A0_2.elements
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L21_2 = L19_2
    L20_2 = L19_2.get_grouping_type
    L20_2 = L20_2(L21_2)
    if L9_2 ~= L20_2 then
      L21_2 = L13_2
      L21_2()
      L4_2 = 4
      L9_2 = L20_2
      L11_2 = L19_2.height
      L21_2 = "div_"
      L22_2 = L9_2
      L21_2 = L21_2 .. L22_2
      L23_2 = L1_2
      L22_2 = L1_2.findWidget
      L24_2 = L21_2
      L22_2 = L22_2(L23_2, L24_2)
      if not L22_2 then
        L23_2 = L1_2
        L22_2 = L1_2.createWidget
        L24_2 = "Widget"
        L25_2 = "nx_common_panel_light"
        L26_2 = MyGUI
        L26_2 = L26_2.IntCoord
        L27_2 = 0
        L28_2 = L10_2.y
        L29_2 = L1_2.canvasSize
        L29_2 = L29_2.width
        L30_2 = L7_2
        L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
        L27_2 = MyGUI
        L27_2 = L27_2.Align
        L27_2 = L27_2()
        L28_2 = L21_2
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      end
      L22_2.colour = "#13344a"
      L23_2 = {}
      L24_2 = 0
      L25_2 = L10_2.y
      L23_2[1] = L24_2
      L23_2[2] = L25_2
      L22_2.position = L23_2
      L24_2 = A0_2
      L23_2 = A0_2.fill_category
      L25_2 = L22_2
      L26_2 = L9_2
      L23_2(L24_2, L25_2, L26_2)
      L23_2 = L10_2.y
      L23_2 = L23_2 + L6_2
      L23_2 = L23_2 + L7_2
      L10_2.y = L23_2
      L24_2 = L19_2
      L23_2 = L19_2.get_donate_type
      L23_2 = L23_2(L24_2)
      L24_2 = L7_1.donate_type
      L24_2 = L24_2.weekly_hero
      if L23_2 == L24_2 then
        L24_2 = A0_2
        L23_2 = A0_2.fill_weekly_offer
        L25_2 = L22_2
        L26_2 = L1_1.instance
        L26_2 = L26_2.model
        L26_2 = L26_2.user
        L26_2 = L26_2.weekly_hero
        L27_2 = A0_2.weekly_params
        L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
        if L23_2 then
          L23_2 = {}
          L24_2 = L1_2.canvasSize
          L24_2 = L24_2.width
          L25_2 = L7_2 * 2
          L23_2[1] = L24_2
          L23_2[2] = L25_2
          L22_2.size = L23_2
          L23_2 = L10_2.y
          L23_2 = L23_2 + L7_2
          L10_2.y = L23_2
        end
      else
        L24_2 = L19_2
        L23_2 = L19_2.get_donate_type
        L23_2 = L23_2(L24_2)
        L24_2 = L7_1.donate_type
        L24_2 = L24_2.sale_day
        if L23_2 == L24_2 then
          L4_2 = -10
          L24_2 = A0_2
          L23_2 = A0_2.fill_sale_day
          L25_2 = L22_2
          L26_2 = L1_2
          L27_2 = {}
          L28_2 = L10_2.x
          L29_2 = L10_2.y
          L27_2[1] = L28_2
          L27_2[2] = L29_2
          L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
          L24_2 = L10_2.x
          L25_2 = L23_2.width
          L24_2 = L24_2 + L25_2
          L24_2 = L24_2 + L4_2
          L10_2.x = L24_2
          L11_2 = L23_2.height
        end
      end
    elseif L12_2 == L8_2 then
      L21_2 = L13_2
      L21_2()
    end
    L22_2 = L19_2
    L21_2 = L19_2.update_layout
    L23_2 = {}
    L24_2 = L10_2.x
    L25_2 = L10_2.y
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L24_2 = L1_2
    
    function L25_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_item_mouse_clicked
      L2_3 = L19_2
      L0_3(L1_3, L2_3)
    end
    
    L21_2(L22_2, L23_2, L24_2, L25_2)
    L21_2 = L10_2.x
    L22_2 = L19_2.width
    L21_2 = L21_2 + L22_2
    L21_2 = L21_2 + L4_2
    L10_2.x = L21_2
    L12_2 = L12_2 + 1
  end
  L15_2 = L13_2
  L15_2()
  L15_2 = {}
  L16_2 = L1_2.canvasSize
  L16_2 = L16_2.width
  L17_2 = L10_2.y
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L1_2.canvasSize = L15_2
end

L34_1.fill_items = L36_1

function L36_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "gems_all_tb"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A1_2
  end
  L7_2 = {}
  L8_2 = L6_2.absolutePosition
  L8_2 = L8_2.left
  L9_2 = L6_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 / 2
  L8_2 = L8_2 + L9_2
  L9_2 = L6_2.absolutePosition
  L9_2 = L9_2.top
  L10_2 = L6_2.size
  L10_2 = L10_2.height
  L10_2 = L10_2 / 2
  L9_2 = L9_2 + L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = A0_2.scene
  L9_2 = L8_2
  L8_2 = L8_2.drop_resource
  L10_2 = {}
  L12_2 = A2_2
  L11_2 = A2_2.get_locker
  L13_2 = "gems"
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.locker = L11_2
  L10_2.count = A3_2
  L10_2.start_pos = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = ui_event_sound
  L9_2 = "purchase_crystall"
  L8_2(L9_2)
  L8_2 = ipairs
  L9_2 = A0_2.elements
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.root
    if L13_2 then
      L13_2 = L12_2.root
      if L13_2 == A1_2 then
        L14_2 = L12_2
        L13_2 = L12_2.drop_rewards
        L15_2 = A0_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  if A5_2 then
    L8_2 = A5_2.subscribe_energy
    if L8_2 then
      L8_2 = A0_2.scene
      L9_2 = L8_2
      L8_2 = L8_2.drop_resource
      L10_2 = {}
      L12_2 = A2_2
      L11_2 = A2_2.get_locker
      L13_2 = "energy"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.locker = L11_2
      L11_2 = A5_2.subscribe_energy
      L10_2.count = L11_2
      L10_2.start_pos = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L8_2 = L34_1.drop_legend_quantums
  L9_2 = A5_2
  L10_2 = A2_2
  L8_2(L9_2, L10_2)
end

L34_1.drop_rewards = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A0_2 then
    L2_2 = A0_2.legend_quantums
    if L2_2 then
      L2_2 = A0_2.legend_quantums
      L2_2 = #L2_2
      if 0 < L2_2 then
        L2_2 = require
        L3_2 = "window.collection.collection_chest_opening_modal"
        L2_2 = L2_2(L3_2)
        L3_2 = L2_2
        L4_2 = {}
        L5_2 = {}
        L5_2.type = "legend"
        L5_2.scale = 0.3
        L4_2[1] = L5_2
        L5_2 = {}
        L6_2 = A0_2.legend_quantums
        L5_2[1] = L6_2
        L6_2 = A1_2
        L3_2 = L3_2(L4_2, L5_2, L6_2)
        L5_2 = L3_2
        L4_2 = L3_2.show
        L4_2(L5_2)
      end
    end
  end
end

L34_1.drop_legend_quantums = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L2_2.type = "gems"
  L3_2 = A0_2.gems
  L2_2.count = L3_2
  L3_2 = A1_2.type
  L4_2 = L7_1.donate_type
  L4_2 = L4_2.waterfall_offer
  if L3_2 == L4_2 then
    L3_2 = A0_2.waterfall_type
    if not L3_2 then
      L3_2 = ""
    end
    L2_2.sub_type = L3_2
    L3_2 = A1_2.price
    L2_2.value = L3_2
  else
    L3_2 = A1_2.type
    L4_2 = L7_1.donate_type
    L4_2 = L4_2.guild_battle_pass
    if L3_2 == L4_2 then
      L3_2 = L1_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.guild_battle_pass
      L4_2 = L3_2
      L3_2 = L3_2.get_current_season_id
      L3_2 = L3_2(L4_2)
      L2_2.value = L3_2
    else
      L3_2 = A1_2.type
      L4_2 = L7_1.donate_type
      L4_2 = L4_2.collection
      if L3_2 ~= L4_2 then
        L3_2 = A1_2.type
        L4_2 = L7_1.donate_type
        L4_2 = L4_2.fortune_pass
        if L3_2 ~= L4_2 then
          L3_2 = A1_2.type
          L4_2 = L7_1.donate_type
          L4_2 = L4_2.tournament_pass
          if L3_2 ~= L4_2 then
            goto lbl_50
          end
        end
      end
      L3_2 = A0_2.pass_sale
      if not L3_2 then
        L3_2 = ""
      end
      L2_2.sub_type = L3_2
    end
  end
  ::lbl_50::
  return L2_2
end

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = nil
  if A0_2 then
    L3_2 = A0_2.message_code
    if L3_2 then
      L2_2 = A0_2.message_code
  end
  elseif A0_2 then
    L3_2 = A0_2.error
    if L3_2 then
      L3_2 = A0_2.error
      if L3_2 == "network" then
        L2_2 = A0_2.error
      end
    end
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "donate_sync_failed"
  L6_2 = {}
  L6_2.mechanics = "payment"
  L6_2.k1 = A1_2
  L6_2.k2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

function L38_1()
  local L0_2, L1_2
  L0_2 = platform
  L0_2 = L0_2.os
  if L0_2 == "emscripten" then
    L0_2 = application
    L0_2 = L0_2.app
    L1_2 = L0_2
    L0_2 = L0_2.GetCanvasNetwork
    L0_2 = L0_2(L1_2)
    if L0_2 == "od" or L0_2 == "vk" or L0_2 == "fb" then
      L1_2 = application
      L1_2 = L1_2.app
      L1_2 = L1_2.FullScreen
      if L1_2 then
        L1_2 = application
        L1_2 = L1_2.app
        L1_2.FullScreen = false
      end
    end
  end
end

L34_1.reset_fullscreen = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.is_payments_available
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = L9_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["payment_unavailable.msg"]
    L6_2.text = L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = L5_1
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = require
    L6_2 = "window.vip.credits_payment"
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.wait_close
    L6_2(L7_2)
    L6_2 = L5_2.method
    if L6_2 then
      L6_2 = L34_1.purchas_item
      L7_2 = A0_2
      L8_2 = A1_2
      L9_2 = A2_2
      L10_2 = A3_2
      L11_2 = A4_2
      L12_2 = L5_2.method
      return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L5_2 = L34_1.purchas_item
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L10_2 = A4_2
    return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

L34_1.purchas_item_select = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L6_2 = A4_2 or nil
  if not A4_2 then
    L6_2 = {}
  end
  L7_2 = L1_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_vip_level_settings
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.level
  L8_2 = L34_1.reset_fullscreen
  L8_2()
  L8_2 = L13_1.show
  L9_2 = {}
  L8_2 = L8_2(L9_2)
  L9_2 = L4_1
  if A5_2 and A5_2 == "credits" then
    L9_2 = L5_1
  end
  L11_2 = L9_2
  L10_2 = L9_2.purchase_item
  L12_2 = A0_2
  L13_2 = L1_1.instance
  L13_2 = L13_2.user_id
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2, L13_2)
  L13_2 = application
  L13_2 = L13_2.stat
  L14_2 = L13_2
  L13_2 = L13_2.send_event
  L15_2 = "purchase_attempt"
  L16_2 = {}
  L16_2.mechanics = "donate"
  L17_2 = L12_2 or L17_2
  if not L12_2 then
    L17_2 = "unknown"
  end
  L16_2.k1 = L17_2
  L17_2 = L11_2 or L17_2
  if not L11_2 then
    L17_2 = "unknown"
  end
  L16_2.k2 = L17_2
  L13_2(L14_2, L15_2, L16_2)
  if not L10_2 then
    L14_2 = L8_2
    L13_2 = L8_2.close
    L13_2(L14_2)
    L13_2 = A1_2.failed_purchase
    if L13_2 then
      L14_2 = A1_2
      L13_2 = A1_2.failed_purchase
      L15_2 = A2_2
      L13_2(L14_2, L15_2)
    end
    if L11_2 == "delayed" then
      L13_2 = L9_1.show
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["purchase.delayed.title"]
      L14_2.caption = L15_2
      L15_2 = TRSTR
      L15_2 = L15_2["purchase.delayed.text"]
      L14_2.text = L15_2
      L13_2(L14_2)
    elseif L11_2 == "failed_force_commit" then
      L13_2 = L9_1.show
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["purchase.failed_force_commit.title"]
      L14_2.caption = L15_2
      L15_2 = TRSTR
      L15_2 = L15_2["purchase.failed_force_commit.text"]
      L14_2.text = L15_2
      L13_2(L14_2)
    elseif L11_2 == "iap.credits.not_enough" then
      L13_2 = L9_1.show
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2.error
      L14_2.caption = L15_2
      L15_2 = TRSTR
      L15_2 = L15_2["iap.credits.not_enough"]
      L14_2.text = L15_2
      L13_2(L14_2)
    elseif L11_2 ~= "canceled" then
      L13_2 = L9_1.show
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2.error
      L14_2.caption = L15_2
      L15_2 = TRSTR
      L15_2 = L15_2[L11_2]
      L14_2.text = L15_2
      L13_2(L14_2)
    end
  else
    L13_2 = log
    L13_2 = L13_2.info
    L14_2 = "purchase transaction:"
    L15_2 = L10_2.transaction
    L13_2(L14_2, L15_2)
    L13_2 = L1_1.instance
    L14_2 = L13_2
    L13_2 = L13_2.get_purchased_time
    L15_2 = L10_2.transaction
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L8_1.donate
    L15_2 = {}
    L16_2 = L10_2.product_id
    L15_2.product_id = L16_2
    L16_2 = L10_2.type
    L15_2.type = L16_2
    L16_2 = L10_2.sandbox
    L15_2.sandbox = L16_2
    L16_2 = L10_2.transaction
    L15_2.transaction = L16_2
    L16_2 = L10_2.currency
    L15_2.currency = L16_2
    L16_2 = L10_2.currency_amount
    L15_2.currency_amount = L16_2
    L15_2.purchased_at = L13_2
    L16_2 = L6_2.mail_id
    L15_2.mail_id = L16_2
    L14_2 = L14_2(L15_2)
    L15_2 = L1_1.instance
    L15_2 = L15_2.checkers_queue
    L16_2 = L15_2
    L15_2 = L15_2.lock
    L15_2(L16_2)
    L15_2 = L1_1.instance
    L16_2 = L15_2
    L15_2 = L15_2.execute_drop
    L17_2 = L14_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L16_2 = L1_1.instance
      L16_2 = L16_2.model
      L16_2 = L16_2.donate
      L17_2 = A0_2.id
      L16_2 = L16_2[L17_2]
      L16_2 = L16_2.last_purchased_at
      L17_2 = {}
      L17_2.mechanics = "instant_purchase_by_real"
      L18_2 = L12_2 or L18_2
      if not L12_2 then
        L18_2 = "unknown"
      end
      L17_2.k1 = L18_2
      L18_2 = L7_1.donate_type
      L18_2 = L18_2._tostring
      L19_2 = A0_2.type
      L18_2 = L18_2[L19_2]
      L17_2.k2 = L18_2
      L18_2 = L1_1.instance
      L18_2 = L18_2.model
      L18_2 = L18_2.user
      L19_2 = L18_2
      L18_2 = L18_2.get_vip_level
      L18_2 = L18_2(L19_2)
      L17_2.k3 = L18_2
      L18_2 = L36_1
      L19_2 = L14_2
      L20_2 = A0_2
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L0_1.merge
      L20_2 = L17_2
      L21_2 = L18_2
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L14_2.gems
      if 0 < L20_2 then
        L20_2 = application
        L20_2 = L20_2.stat
        L21_2 = L20_2
        L20_2 = L20_2.send_event
        L22_2 = "gain"
        L23_2 = L19_2
        L20_2(L21_2, L22_2, L23_2)
      end
      L20_2 = L14_2.rewards
      if L20_2 then
        L20_2 = L2_1.stat_rewards
        L21_2 = L14_2.rewards
        L22_2 = L17_2
        L23_2 = {}
        L23_2.mechanics = "donate"
        L20_2(L21_2, L22_2, L23_2)
      end
      L20_2 = L1_1.instance
      L21_2 = L20_2
      L20_2 = L20_2.sync_command_commit
      L22_2 = L14_2
      L20_2, L21_2 = L20_2(L21_2, L22_2)
      L23_2 = L8_2
      L22_2 = L8_2.close
      L22_2(L23_2)
      L22_2 = L1_1.instance
      L22_2 = L22_2.checkers_queue
      L23_2 = L22_2
      L22_2 = L22_2.unlock
      L22_2(L23_2)
      if not L20_2 then
        L22_2 = L37_1
        L23_2 = L21_2
        L24_2 = L12_2 or L24_2
        if not L12_2 then
          L24_2 = "unknown"
        end
        L22_2(L23_2, L24_2)
        if L21_2 then
          L22_2 = L21_2.is_server_err
          if L22_2 then
            L22_2 = L21_2.message_code
            if L22_2 then
              L22_2 = L21_2.message_code
              if L22_2 == "verification_failed" then
                L22_2 = log
                L22_2 = L22_2.error
                L23_2 = "[vip]"
                L24_2 = "transaction_was_not_verified skip animate rewards"
                L22_2(L23_2, L24_2)
                L23_2 = L15_2
                L22_2 = L15_2.free
                L22_2(L23_2)
                return
              end
            end
          end
        end
      end
      if A2_2 then
        L22_2 = L34_1.try_drop_tree_points
        L23_2 = A2_2
        L24_2 = L15_2
        L25_2 = L14_2
        L22_2(L23_2, L24_2, L25_2)
        L23_2 = A1_2
        L22_2 = A1_2.drop_rewards
        L24_2 = A2_2
        L25_2 = L15_2
        L26_2 = L14_2.gems
        L27_2 = L14_2.chest_drop
        L28_2 = L14_2
        L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      else
        L23_2 = L15_2
        L22_2 = L15_2.free
        L22_2(L23_2)
      end
      if not A3_2 then
        L23_2 = A1_2
        L22_2 = A1_2.fill_data
        L22_2(L23_2)
        L23_2 = A1_2
        L22_2 = A1_2.fill_items
        L22_2(L23_2)
      end
      L22_2 = A1_2.update_progress
      if L22_2 then
        L23_2 = A1_2
        L22_2 = A1_2.update_progress
        L22_2(L23_2)
      end
      L22_2 = L1_1.instance
      L22_2 = L22_2.model
      L22_2 = L22_2.user
      L23_2 = L22_2
      L22_2 = L22_2.get_vip_level_settings
      L22_2 = L22_2(L23_2)
      L22_2 = L22_2.level
      if L7_2 < L22_2 then
        L22_2 = A1_2.root
        L23_2 = L22_2
        L22_2 = L22_2.findWidget
        L24_2 = "scroll_w"
        L22_2 = L22_2(L23_2, L24_2)
        if L22_2 then
          L22_2.manualScroll = false
        end
        L23_2 = L18_1
        L24_2 = L7_2
        L23_2 = L23_2(L24_2)
        L25_2 = L23_2
        L24_2 = L23_2.show
        L24_2(L25_2)
        L25_2 = L23_2
        L24_2 = L23_2.wait_close
        L24_2(L25_2)
        if L22_2 then
          L22_2.manualScroll = true
        end
      end
      L22_2 = L1_1.instance
      L22_2 = L22_2.model
      L22_2 = L22_2.donate
      L23_2 = A0_2.id
      L22_2 = L22_2[L23_2]
      L22_2 = L22_2.last_purchased_at
      L22_2 = L22_2 == L16_2
      return L22_2
    else
      L17_2 = L8_2
      L16_2 = L8_2.close
      L16_2(L17_2)
      L16_2 = L1_1.instance
      L16_2 = L16_2.checkers_queue
      L17_2 = L16_2
      L16_2 = L16_2.unlock
      L16_2(L17_2)
    end
  end
end

L34_1.purchas_item = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  L4_2 = L7_1.reward_type
  L4_2 = L4_2.excellence_points
  L5_2 = L7_1.reward_type
  L5_2 = L5_2.valor_points
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if A0_2 and A1_2 then
      L9_2 = L7_1.reward_type
      L9_2 = L9_2._tostring
      L9_2 = L9_2[L8_2]
      L10_2 = A2_2[L9_2]
      if not L10_2 then
        L10_2 = 0
      end
      if 0 < L10_2 then
        L11_2 = require
        L12_2 = "ui.scene_manager"
        L11_2 = L11_2(L12_2)
        L12_2 = A0_2
        L14_2 = A0_2
        L13_2 = A0_2.findWidget
        L15_2 = "icon"
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L15_2 = L13_2
          L14_2 = L13_2.isUserString
          L16_2 = L9_2
          L14_2 = L14_2(L15_2, L16_2)
          if L14_2 then
            L12_2 = L13_2
          end
        end
        L14_2 = {}
        L15_2 = L12_2.absolutePosition
        L15_2 = L15_2.left
        L16_2 = L12_2.size
        L16_2 = L16_2.width
        L16_2 = L16_2 / 2
        L15_2 = L15_2 + L16_2
        L16_2 = L12_2.absolutePosition
        L16_2 = L16_2.top
        L17_2 = L12_2.size
        L17_2 = L17_2.height
        L17_2 = L17_2 / 2
        L16_2 = L16_2 + L17_2
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L15_2 = require
        L16_2 = "ui.rewards_fill"
        L15_2 = L15_2(L16_2)
        L16_2 = L15_2.get_reward_icon
        L17_2 = L8_2
        L16_2 = L16_2(L17_2)
        L18_2 = A1_2
        L17_2 = A1_2.get_locker
        L19_2 = L16_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L11_2.current_scene
        L19_2 = L18_2
        L18_2 = L18_2.drop_resource
        L20_2 = {}
        L20_2.locker = L17_2
        L20_2.start_pos = L14_2
        L20_2.count = L10_2
        L18_2(L19_2, L20_2)
        L19_2 = A1_2
        L18_2 = A1_2.remove_locker
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
    end
  end
end

L34_1.try_drop_tree_points = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L34_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if not L2_2 then
    L2_2 = A1_2.subscription_upgraded
    if not L2_2 then
      L2_2 = A1_2.subscription_bought
      if not L2_2 then
        goto lbl_21
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_items
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_progress
  L2_2(L3_2)
  ::lbl_21::
end

L34_1.process_events = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L34_1.purchas_item_select
    L1_3 = A1_2
    L2_3 = A0_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_credits
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L34_1.on_purchase_item = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.open_free_pair_chest
  L4_2 = {}
  L4_2.chest_id = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_data
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_items
    L4_2(L5_2)
  end
end

L34_1.get_free_chest = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.absolutePosition
  L4_2 = L3_2.left
  L5_2 = A1_2.width
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L5_2 = L3_2.top
  L6_2 = A1_2.height
  L6_2 = L6_2 / 2
  L5_2 = L5_2 + L6_2
  L6_2 = A0_2.card_popup
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = A0_2.card_popup
  L9_2 = L8_2
  L8_2 = L8_2.get_baloon_pos_point_vert
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L4_2
  L12_2 = L5_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
end

L34_1.show_card_popup = L38_1

function L38_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L19_1
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L34_1.on_vip_description_MouseButtonClick = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._vip_subscription_panel
  L4_2 = L3_2
  L3_2 = L3_2.get_widget_by_subscription_id
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L6_1.donate
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = "gamedata/art/purchase_icons/"
  L6_2 = L4_2.icon
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = L5_2
  L9_2 = false
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.absolutePosition
  L8_2 = L3_2.absolutePosition
  L9_2 = L16_1.play
  L10_2 = {}
  L10_2.modal = A0_2
  L10_2.icon = L6_2
  L11_2 = {}
  L12_2 = L7_2.left
  L13_2 = L7_2.top
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.start_pos = L11_2
  L11_2 = {}
  L12_2 = L8_2.left
  L13_2 = L8_2.top
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.end_pos = L11_2
  L10_2.time = 0.8
  L10_2.hide_time = 0.05
  L10_2.start_scale = 0.3
  L10_2.end_scale = 0.3
  L11_2 = {}
  L12_2 = 0
  L13_2 = -100
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.delta = L11_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2._vip_subscription_panel
    L1_3 = L0_3
    L0_3 = L0_3.update
    L0_3(L1_3)
  end
  
  L10_2.on_end = L11_2
  L9_2(L10_2)
end

L34_1.drop_card = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = require
  L6_2 = "window.quests.quests_tab"
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.quests_daily
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  L7_2 = L8_1.take_quest
  L8_2 = {}
  L8_2.type = "daily"
  L8_2.quest_id = A1_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L1_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.execute_drop
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = "daily_events"
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.send_event
      L12_2 = L9_2
      L13_2 = "_complete"
      L12_2 = L12_2 .. L13_2
      L13_2 = {}
      L14_2 = L9_2
      L13_2.k1 = A1_2
      L13_2[1] = L14_2
      L10_2(L11_2, L12_2, L13_2)
      if L6_2 then
        L10_2 = L6_2.triggers
        L10_2 = L10_2[1]
        L10_2 = L10_2.type
        L11_2 = L7_1.quest_trigger_type
        L11_2 = L11_2.payment_active
        if L10_2 == L11_2 then
          L10_2 = L5_2.stat_subscribe_rewards
          L11_2 = L6_2
          L12_2 = L7_2.rewards
          L10_2(L11_2, L12_2)
      end
      else
        L10_2 = L2_1.stat_rewards
        L11_2 = L7_2.rewards
        L12_2 = {}
        L13_2 = L9_2
        L12_2.k1 = A1_2
        L12_2[1] = L13_2
        L10_2(L11_2, L12_2)
      end
      L10_2 = L14_1.drop_rewards
      L11_2 = A2_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.drop_card
      L12_2 = A3_2
      L13_2 = A4_2
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = A0_2
      L10_2 = A0_2.fill_data
      L10_2(L11_2)
      L11_2 = A0_2
      L10_2 = A0_2.fill_items
      L10_2(L11_2)
      L10_2 = L34_1.drop_legend_quantums
      L11_2 = L7_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L11_2 = L8_2
      L10_2 = L8_2.free
      L10_2(L11_2)
    end
  end
end

L34_1.take_quest = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.generate_monthly_chests
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L34_1.regenerate_monthly_chests = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.elements
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.failed_purchase
    if L7_2 then
      L7_2 = L6_2.root
      if L7_2 then
        L7_2 = L6_2.root
        if L7_2 == A1_2 then
          L8_2 = L6_2
          L7_2 = L6_2.failed_purchase
          L7_2(L8_2)
        end
      end
    end
  end
end

L34_1.failed_purchase = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._week_of_gifts_panel
  L2_2 = L1_2
  L1_2 = L1_2.is_visible
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._week_of_gifts_panel_visible
  if L2_2 == L1_2 then
    return
  end
  L2_2 = A0_2._week_of_gifts_panel_visible
  L2_2 = L2_2 ~= nil
  L3_2 = 0
  L4_2 = A0_2._week_of_gifts_panel
  L4_2 = L4_2.vip_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 0
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  if L1_2 then
    L4_2 = A0_2._week_of_gifts_panel
    L4_2 = L4_2.vip_gui
    L4_2 = L4_2.height
    L3_2 = L3_2 + L4_2
  end
  L4_2 = A0_2._vip_champion_panel
  L4_2 = L4_2.vip_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 0
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L4_2 = A0_2._vip_champion_panel
  L4_2 = L4_2.vip_gui
  L4_2 = L4_2.height
  L4_2 = L3_2 + L4_2
  L3_2 = L4_2 + 2
  L4_2 = A0_2._vip_chest_panel
  L4_2 = L4_2.vip_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 0
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L4_2 = A0_2._vip_subscription_panel
  L4_2 = L4_2.subscription_panel_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = 222
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L4_2 = A0_2._vip_chest_panel
  L4_2 = L4_2.vip_gui
  L4_2 = L4_2.height
  L4_2 = L3_2 + L4_2
  L3_2 = L4_2 + 2
  A0_2._items_start_y = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "empty_message"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._empty_message_position
  if not L5_2 then
    L5_2 = L4_2.position
  end
  A0_2._empty_message_position = L5_2
  L5_2 = A0_2._empty_message_size
  if not L5_2 then
    L5_2 = L4_2.size
  end
  A0_2._empty_message_size = L5_2
  if L1_2 then
    L5_2 = A0_2._week_of_gifts_panel
    L5_2 = L5_2.vip_gui
    L5_2 = L5_2.height
    if L5_2 then
      goto lbl_85
    end
  end
  L5_2 = 0
  ::lbl_85::
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = A0_2._empty_message_position
  L7_2 = L7_2.left
  L8_2 = A0_2._empty_message_position
  L8_2 = L8_2.top
  L8_2 = L8_2 + L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2._empty_message_size
  L7_2 = L7_2.width
  L8_2 = A0_2._empty_message_size
  L8_2 = L8_2.height
  L8_2 = L8_2 - L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.size = L6_2
  A0_2._week_of_gifts_panel_visible = L1_2
  if L2_2 then
    L7_2 = A0_2
    L6_2 = A0_2.fill_items
    L6_2(L7_2)
  end
end

L34_1.update_week_of_gifts_layout = L38_1
return L34_1
