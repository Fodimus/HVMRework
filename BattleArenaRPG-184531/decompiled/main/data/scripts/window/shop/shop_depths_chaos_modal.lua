local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.tab_bar"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.shop.shop_base_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.shop.pass_shop_sell.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.shop.pass_shop_sell.resourse_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.shop.pass_shop_sell.skillpoints_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.shop.pass_shop_sell.common_stone_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.shop.pass_shop_sell.avatar_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.shop.pass_shop_sell.rune_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.shop.pass_shop_sell.rnd_rune_cell"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.rewards_fill"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.notification_popup"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.actions.depths_chaos.season_shop_tab"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.actions.depths_chaos.shop_tab"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.actions.depths_chaos.souls_shop_tab"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.name = "shop_depths_chaos_modal"
L20_1.parent_visible = true
L21_1 = L5_1.register_resource_ui
L20_1.register_resource_ui = L21_1
L21_1 = L5_1.discard_resource_items
L20_1.discard_resource_items = L21_1
L21_1 = L5_1.update_new
L20_1.update_new = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L20_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = "depths_chaos"
  L3_2(L4_2, L5_2)
  A0_2.layout = "ui/shop/depths_chaos_market_window.layout"
  L3_2 = {}
  L4_2 = L17_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.season_shop = L4_2
  L4_2 = L18_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.shop = L4_2
  L4_2 = L19_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.souls_shop = L4_2
  A0_2.tabs = L3_2
  A0_2._sale_mechanics = "depths_chaos_sale"
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = "season_shop"
  end
  A0_2.active_tab_name = L3_2
  L3_2 = {}
  A0_2._resource_items = L3_2
  A0_2._time = 0
  A0_2._window = A2_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_event
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.reskin
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "goto_souls_shop"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L6_2 = "depths_chaos."
    L7_2 = L3_2
    L8_2 = ".shop_tab"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L4_2.caption = L5_2
  end
  L3_2 = L2_1
  L4_2 = A0_2
  L5_2 = "tabs_panel"
  L6_2 = A0_2.tabs
  L7_2 = A0_2.active_tab_name
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.tab_bar = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_dots
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.register_resource_ui
  L5_2 = "add_coins_panel"
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.register_resource_ui
  L5_2 = "add_coins2_panel"
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.register_resource_ui
  L5_2 = "add_souls_panel"
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.register_resource_ui
  L5_2 = "add_gems_label_button"
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_coins_label
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_new
  L3_2(L4_2)
end

L20_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ipairs
  L2_2 = A0_2._resource_items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._resource
    if not L6_2 then
      L6_2 = {}
    end
    L6_2 = L6_2._lockers
    L7_2 = pairs
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L10_2
      L12_2 = L10_2.free
      L12_2(L13_2)
    end
  end
end

L20_1.check_coins_label = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.get_current_tab
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L1_2.on_show_modal
      if L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.on_show_modal
        L2_2(L3_2)
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_new
  L1_2(L2_2)
end

L20_1.on_show_modal = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
  L1_2 = A0_2._window
  if L1_2 then
    L1_2 = A0_2._window
    L2_2 = L1_2
    L1_2 = L1_2.update_shop_panel
    L1_2(L2_2)
  end
end

L20_1.update_dots = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.depths_chaos_coins
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["depths_chaos_coins.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.on_add_coins_panel_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.depths_chaos_coins2
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["depths_chaos_coins2.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.on_add_coins2_panel_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos_quests.souls"]
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["depths_chaos_quests.souls_descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.on_add_souls_panel_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L20_1.on_add_gems_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L20_1.on_add_gems_label_button_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = nil
  L6_2 = A2_2
  L5_2 = A2_2.get_type
  L5_2 = L5_2(L6_2)
  L6_2 = L4_1.reward_type
  L6_2 = L6_2.item
  if L5_2 == L6_2 then
    L6_2 = L8_1
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L4_2 = L6_2
  else
    L6_2 = L4_1.reward_type
    L6_2 = L6_2.rune
    if L5_2 == L6_2 then
      L6_2 = L13_1
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A0_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2 = L6_2
    else
      L6_2 = L4_1.extra_reward_type
      L6_2 = L6_2.rune_rnd
      if L5_2 ~= L6_2 then
        L6_2 = L4_1.extra_reward_type
        L6_2 = L6_2.titans_rune_rnd
        if L5_2 ~= L6_2 then
          goto lbl_41
        end
      end
      L6_2 = L14_1
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A0_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2 = L6_2
      goto lbl_85
      ::lbl_41::
      L6_2 = L4_1.reward_type
      L6_2 = L6_2.avatar
      if L5_2 == L6_2 then
        L6_2 = L12_1
        L7_2 = A1_2
        L8_2 = A2_2
        L9_2 = A0_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L4_2 = L6_2
      else
        L6_2 = L4_1.extra_reward_type
        L6_2 = L6_2.skillpoints
        if L5_2 == L6_2 then
          L6_2 = L10_1
          L7_2 = A1_2
          L8_2 = A2_2
          L9_2 = A0_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L4_2 = L6_2
        else
          L6_2 = L4_1.extra_reward_type
          L6_2 = L6_2.common_soul_stone_rnd
          if L5_2 == L6_2 then
            L6_2 = L11_1
            L7_2 = A1_2
            L8_2 = A2_2
            L9_2 = A0_2
            L6_2 = L6_2(L7_2, L8_2, L9_2)
            L4_2 = L6_2
          else
            L6_2 = L15_1.get_reward_icon
            L7_2 = L5_2
            L6_2 = L6_2(L7_2)
            if L6_2 then
              L7_2 = L9_1
              L8_2 = A1_2
              L9_2 = A2_2
              L10_2 = A0_2
              L7_2 = L7_2(L8_2, L9_2, L10_2)
              L4_2 = L7_2
            end
          end
        end
      end
    end
  end
  ::lbl_85::
  return L4_2
end

L20_1.create_item = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L16_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1.show_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.discard_resource_items
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = require
    L4_2 = "window.choose_pass.choose_depths_chaos_pass_modal"
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L20_1.on_lock_tap_click = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos
  return L1_2
end

L20_1.get_event_model = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_event_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_pass_for_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = TRSTR
    L5_2 = "depths_chaos.pass_name."
    L6_2 = L3_2
    L5_2 = L5_2 .. L6_2
    L4_2 = L4_2[L5_2]
    return L4_2
  else
    L4_2 = ""
    return L4_2
  end
end

L20_1.get_pass_name = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L20_1.process_events = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer_panel
    L2_2(L3_2)
    L2_2 = A0_2._need_close
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L20_1.update = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L5_2 - L3_2
  if L6_2 < 0 then
    L6_2 = 0
    A0_2._need_close = true
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "timer"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_1.timediff_tostring
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
end

L20_1.update_timer_panel = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.tab_bar
  if L2_2 then
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.get_current_tab
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.do_refresh
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L20_1.on_refresh_MouseButtonClick = L21_1
return L20_1
