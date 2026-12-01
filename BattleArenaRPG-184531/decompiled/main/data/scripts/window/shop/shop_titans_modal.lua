local L0_288061, L14_288075 = require, "utils.common"
L0_288061 = L0_288061(L14_288075)
L14_288075 = require
local L14_288075, L2_288063 = L14_288075("model.defs"), "model.defs"
L2_288063 = require
local L2_288063, L3_288064 = L2_288063("client.context"), "client.context"
L3_288064 = require
local L3_288064, L4_288065 = L3_288064("model.constants"), "model.constants"
L4_288065 = require
local L4_288065, L5_288066 = L4_288065("window.shop.shop_base_modal"), "window.shop.shop_base_modal"
L5_288066 = require
local L5_288066, L6_288067 = L5_288066("window.vip.vip_shop_modal"), "window.vip.vip_shop_modal"
L6_288067 = require
local L6_288067, L7_288068 = L6_288067("utils.time"), "utils.time"
L7_288068 = require
local L7_288068, L8_288069 = L7_288068("window.titans.shop.shop_cell_item"), "window.titans.shop.shop_cell_item"
L8_288069 = require
local L8_288069, L9_288070 = L8_288069("window.titans.shop.shop_cell_resourse"), "window.titans.shop.shop_cell_resourse"
L9_288070 = require
local L9_288070, L10_288071 = L9_288070("window.titans.shop.shop_cell_titan_item"), "window.titans.shop.shop_cell_titan_item"
L10_288071 = require
local L10_288071, L11_288072 = L10_288071("ui.rewards_fill"), "ui.rewards_fill"
L11_288072 = require
L11_288072 = L11_288072("ui.notification_popup")
local L12_288073 = L0_288061.class, L4_288065
local L12_288073, L13_288074 = L12_288073(L4_288065), L4_288065
L12_288073.name = "shop_titans_modal"

function L13_288074(A0_288076)
  local L2_288077 = L12_288073.baseclass._init, A0_288076, "titans"
  L2_288077(A0_288076, "titans")
  local L3_288078 = A0_288076
  A0_288076.layout = "ui/shop/titans_market_window.layout"
end

L12_288073._init = L13_288074

function L13_288074(A0_288079)
  L12_288073.baseclass.on_show(A0_288079)
  A0_288079.coins_label = A0_288079:register_resource_ui("add_coins_label_button")
  local L1_288080, L2_288081 = A0_288079.register_resource_ui, A0_288079, "add_gems_label_button"
  L1_288080(L2_288081, "add_gems_label_button")
  local L3_288082 = "add_gems_label_button"
  L1_288080 = A0_288079.root
  L2_288081 = TRSTR
  L2_288081 = L2_288081["shop.name.titans"]
  L1_288080.caption = L2_288081
end

L12_288073.on_show = L13_288074

function L13_288074(A0_288083)
  A0_288083:update_window()
end

L12_288073.on_show_modal = L13_288074

function L13_288074(A0_288084)
  L12_288073.baseclass.update_window(A0_288084)
  local L2_288085 = L12_288073.baseclass.update_window
end

L12_288073.update_window = L13_288074

function L13_288074(A0_288086)
  local L1_288087
  L1_288087 = L2_288063.instance
  local L2_288088 = A0_288086:get_model()
  local L3_288089 = L1_288087:server_time()
  local L4_288090, L5_288091 = L2_288088:get_next_refresh_time(), L2_288088
  L5_288091 = L6_288067.timestamp_to_time
  local L5_288091, L6_288092 = L5_288091(L4_288090 + application.app.UTCOffset), L4_288090 + application.app.UTCOffset
  L6_288092 = L6_288067.timestamp_to_time
  local L6_288092, L7_288093 = L6_288092(L3_288089 + application.app.UTCOffset), L3_288089 + application.app.UTCOffset
  L7_288093 = L5_288091.minutes
  if L7_288093 < 10 then
    local L8_288094 = "0", L7_288093
    L7_288093 = L8_288094 .. L7_288093
  end
  L8_288094 = TRSTR
  L8_288094 = L8_288094["shop.today"]
  if L6_288092.day_of_week ~= L5_288091.day_of_week then
    L8_288094 = TRSTR["shop.tomorrow"]
  end
  local L12_288098 = A0_288086.root:findWidget("refresh_label")
  local L13_288099 = L0_288061.format
  L13_288099 = L13_288099({
    TRSTR["shop.refresh_at_format"],
    day = L8_288094,
    hh = L5_288091.hours,
    mm = L7_288093
  })
  L12_288098.caption = L13_288099
  L13_288099 = A0_288086
  L12_288098 = A0_288086.setup_refresh
  L12_288098(L13_288099)
end

L12_288073.setup_window = L13_288074

function L13_288074(A0_288100)
  local L1_288101, L2_288102, L3_288103
  L1_288101 = L1_288062.titans_shop_slots
  L1_288101 = L1_288101.by_type
  L2_288102 = A0_288100.slot_type
  L1_288101 = L1_288101[L2_288102]
  if L1_288101 then
    L2_288102 = L1_288101.variants
    L2_288102 = L2_288102.by_id
    L3_288103 = A0_288100.variant_id
    L2_288102 = L2_288102[L3_288103]
    if L2_288102 then
      L3_288103 = L2_288102.show_priority
      L3_288103 = L3_288103 or 100500
      return L3_288103
    end
  end
  L2_288102 = 100500
  return L2_288102
end

function L12_288073.sort_items(A0_288104)
  local L3_288107 = table.sort
  local L2_288106 = A0_288104.items, function(A0_288108, A1_288109)
    local L2_288110 = L13_288074, A0_288108.item
    L2_288110 = L2_288110(A0_288108.item)
    local L3_288111 = L13_288074, A1_288109.item
    L3_288111 = L3_288111(A1_288109.item)
    if L2_288110 == L3_288111 then
      local L4_288112 = A0_288108.item:get_id()
      local L5_288113, L6_288114 = A1_288109.item:get_id(), A1_288109.item
      repeat
        L6_288114 = L4_288112 < L5_288113
        do return L6_288114 end
        do break end -- pseudo-goto
        L4_288112 = L2_288110 < L3_288111
        return L4_288112
      until true
    end
  end
  L3_288107(L2_288106, function(A0_288108, A1_288109)
    local L2_288110 = L13_288074, A0_288108.item
    L2_288110 = L2_288110(A0_288108.item)
    local L3_288111 = L13_288074, A1_288109.item
    L3_288111 = L3_288111(A1_288109.item)
    if L2_288110 == L3_288111 then
      local L4_288112 = A0_288108.item:get_id()
      local L5_288113, L6_288114 = A1_288109.item:get_id(), A1_288109.item
      repeat
        L6_288114 = L4_288112 < L5_288113
        do return L6_288114 end
        do break end -- pseudo-goto
        L4_288112 = L2_288110 < L3_288111
        return L4_288112
      until true
    end
  end)
end

function L12_288073.on_add_coins_label_button_MouseButtonClick(A0_288115, A1_288116)
  local L2_288117, L3_288118 = A0_288115.show_popup, A0_288115, A1_288116
  local L4_288119 = A1_288116, TRSTR
  local L6_288121 = TRSTR.titans_coins, "\n", TRSTR
  local L6_288121, L7_288122 = L6_288121 .. "\n" .. TRSTR["titans_coins.descr"], "\n"
  L2_288117(L3_288118, L4_288119, L6_288121)
end

function L12_288073.on_add_gems_MouseButtonClick(A0_288123)
  L5_288066():show()
  local L2_288124 = L5_288066().show
end

function L12_288073.on_add_gems_label_button_MouseButtonClick(A0_288125)
  A0_288125:on_add_gems_MouseButtonClick()
end

function L12_288073.on_close_MouseButtonClick(A0_288126)
  A0_288126:on_window_close_pressed()
end

function L12_288073.create_item(A0_288127, A1_288128, A2_288129)
  local L3_288130, L4_288131 = A2_288129:get_type(), A2_288129
  L4_288131 = L10_288071.get_reward_icon
  local L4_288131, L5_288132 = L4_288131(L3_288130), L3_288130
  L5_288132 = nil
  if L4_288131 then
    L5_288132 = L8_288069(A1_288128, A2_288129, A0_288127.window)
  elseif L3_288130 == L3_288064.extra_reward_type.titan_item then
    L5_288132 = L9_288070(A1_288128, A2_288129, A0_288127.window)
    L5_288132._layout = "item_cell"
  elseif L3_288130 == L3_288064.extra_reward_type.item then
    local L6_288133 = L7_288068, A1_288128
    local L7_288134 = A1_288128, A2_288129
    local L8_288135 = A2_288129, A0_288127.window
    local L6_288133, L9_288136 = L6_288133(L7_288134, L8_288135, A0_288127.window), A0_288127.window
    L5_288132 = L6_288133
    L5_288132._layout = "item_cell"
  end
  return L5_288132
end

function L12_288073.show_popup(A0_288137, A1_288138, A2_288139)
  if not A0_288137.notification_popup then
    local L7_288144 = L11_288072, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_288137.root
    local L8_288145 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_288137.root)
    L8_288145 = L8_288145[1]
    L7_288144 = L7_288144(L8_288145)
    A0_288137.notification_popup = L7_288144
  end
  L7_288144 = A0_288137.notification_popup
  L8_288145 = L7_288144
  L7_288144 = L7_288144.show_on_widget
  local L5_288142 = A1_288138, A2_288139
  L7_288144(L8_288145, L5_288142, A2_288139)
  local L6_288143 = A2_288139
end

function L12_288073.on_close(A0_288146)
  if A0_288146.notification_popup then
    A0_288146.notification_popup:close()
  end
  local L1_288147 = L12_288073.baseclass.on_close, A0_288146
  L1_288147(A0_288146)
  local L2_288148 = A0_288146
end

return L12_288073
