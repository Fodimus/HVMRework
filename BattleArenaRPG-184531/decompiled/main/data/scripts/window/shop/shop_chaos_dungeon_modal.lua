local L0_286900, L14_286914 = require, "utils.common"
L0_286900 = L0_286900(L14_286914)
L14_286914 = require
local L14_286914, L2_286902 = L14_286914("model.defs"), "model.defs"
L2_286902 = require
local L2_286902, L3_286903 = L2_286902("client.context"), "client.context"
L3_286903 = require
local L3_286903, L4_286904 = L3_286903("model.constants"), "model.constants"
L4_286904 = require
local L4_286904, L5_286905 = L4_286904("window.shop.shop_base_modal"), "window.shop.shop_base_modal"
L5_286905 = require
local L5_286905, L6_286906 = L5_286905("window.vip.vip_shop_modal"), "window.vip.vip_shop_modal"
L6_286906 = require
local L6_286906, L7_286907 = L6_286906("utils.time"), "utils.time"
L7_286907 = require
local L7_286907, L8_286908 = L7_286907("window.actions.hero_event.shop_cell_item"), "window.actions.hero_event.shop_cell_item"
L8_286908 = require
local L8_286908, L9_286909 = L8_286908("window.actions.hero_event.shop_cell_resourse"), "window.actions.hero_event.shop_cell_resourse"
L9_286909 = require
local L9_286909, L10_286910 = L9_286909("window.actions.hero_event.shop_cell_skillpoints"), "window.actions.hero_event.shop_cell_skillpoints"
L10_286910 = require
local L10_286910, L11_286911 = L10_286910("ui.rewards_fill"), "ui.rewards_fill"
L11_286911 = require
L11_286911 = L11_286911("ui.notification_popup")
local L12_286912 = L0_286900.class, L4_286904
local L12_286912, L13_286913 = L12_286912(L4_286904), L4_286904
L12_286912.name = "shop_he_modal"

function L13_286913(A0_286915)
  local L2_286916 = L12_286912.baseclass._init, A0_286915, "market"
  L2_286916(A0_286915, "market")
  local L3_286917 = A0_286915
  A0_286915.layout = "ui/shop/he_market_window.layout"
end

L12_286912._init = L13_286913

function L13_286913(A0_286918)
  L12_286912.baseclass.on_show(A0_286918)
  A0_286918.coins_label = A0_286918:register_resource_ui("add_coins_label_button")
  A0_286918:register_resource_ui("add_gems_label_button")
  A0_286918.root.caption = TRSTR["shop.name.hero_event"]
  local L1_286919 = A0_286918.root.findWidget, A0_286918.root, "resource_panel"
  L1_286919 = L1_286919(A0_286918.root, "resource_panel")
  local L2_286920 = L1_286919.findWidget, L1_286919, "add_coins_label_button"
  L2_286920 = L2_286920(L1_286919, "add_coins_label_button")
  local L3_286921 = L2_286920.findWidget, L2_286920, "icon"
  L3_286921 = L3_286921(L2_286920, "icon")
  local L4_286922 = MyGUI.IntPoint, L3_286921.left
  local L5_286923 = L3_286921.left, 3
  local L4_286922, L6_286924 = L4_286922(L5_286923, 3), 3
  L3_286921.position = L4_286922
end

L12_286912.on_show = L13_286913

function L13_286913(A0_286925)
  A0_286925:update_window()
end

L12_286912.on_show_modal = L13_286913

function L13_286913(A0_286926)
  L12_286912.baseclass.update_window(A0_286926)
  local L2_286927 = L12_286912.baseclass.update_window
end

L12_286912.update_window = L13_286913

function L13_286913(A0_286928)
  local L1_286929
  L1_286929 = L2_286902.instance
  local L2_286930 = A0_286928:get_model()
  local L3_286931 = L1_286929:server_time()
  local L4_286932, L5_286933 = L2_286930:get_next_refresh_time(), L2_286930
  L5_286933 = L6_286906.timestamp_to_time
  local L5_286933, L6_286934 = L5_286933(L4_286932 + application.app.UTCOffset), L4_286932 + application.app.UTCOffset
  L6_286934 = L6_286906.timestamp_to_time
  local L6_286934, L7_286935 = L6_286934(L3_286931 + application.app.UTCOffset), L3_286931 + application.app.UTCOffset
  L7_286935 = L5_286933.minutes
  if L7_286935 < 10 then
    local L8_286936 = "0", L7_286935
    L7_286935 = L8_286936 .. L7_286935
  end
  L8_286936 = TRSTR
  L8_286936 = L8_286936["shop.today"]
  if L6_286934.day_of_week ~= L5_286933.day_of_week then
    L8_286936 = TRSTR["shop.tomorrow"]
  end
  local L12_286940 = A0_286928.root:findWidget("refresh_label")
  local L13_286941 = L0_286900.format
  L13_286941 = L13_286941({
    TRSTR["shop.refresh_at_format"],
    day = L8_286936,
    hh = L5_286933.hours,
    mm = L7_286935
  })
  L12_286940.caption = L13_286941
  L13_286941 = A0_286928
  L12_286940 = A0_286928.setup_refresh
  L12_286940(L13_286941)
end

L12_286912.setup_window = L13_286913

function L13_286913(A0_286942)
  local L1_286943, L2_286944, L3_286945
  L1_286943 = L1_286901.hero_event_shop_slots
  L1_286943 = L1_286943.by_type
  L2_286944 = A0_286942.slot_type
  L1_286943 = L1_286943[L2_286944]
  if L1_286943 then
    L2_286944 = L1_286943.variants
    L2_286944 = L2_286944.by_id
    L3_286945 = A0_286942.variant_id
    L2_286944 = L2_286944[L3_286945]
    if L2_286944 then
      L3_286945 = L2_286944.show_priority
      L3_286945 = L3_286945 or 100500
      return L3_286945
    end
  end
  L2_286944 = 100500
  return L2_286944
end

function L12_286912.sort_items(A0_286946)
  local L3_286949 = table.sort
  local L2_286948 = A0_286946.items, function(A0_286950, A1_286951)
    local L2_286952, L3_286953
    L2_286952 = A0_286950._priority
    L3_286953 = A1_286951._priority
    if L2_286952 == L3_286953 then
      local L4_286954 = A0_286950.item:get_id()
      local L5_286955, L6_286956 = A1_286951.item:get_id(), A1_286951.item
      repeat
        L6_286956 = L4_286954 < L5_286955
        do return L6_286956 end
        do break end -- pseudo-goto
        L4_286954 = L2_286952 < L3_286953
        return L4_286954
      until true
    end
  end
  L3_286949(L2_286948, function(A0_286950, A1_286951)
    local L2_286952, L3_286953
    L2_286952 = A0_286950._priority
    L3_286953 = A1_286951._priority
    if L2_286952 == L3_286953 then
      local L4_286954 = A0_286950.item:get_id()
      local L5_286955, L6_286956 = A1_286951.item:get_id(), A1_286951.item
      repeat
        L6_286956 = L4_286954 < L5_286955
        do return L6_286956 end
        do break end -- pseudo-goto
        L4_286954 = L2_286952 < L3_286953
        return L4_286954
      until true
    end
  end)
end

function L12_286912.on_add_coins_label_button_MouseButtonClick(A0_286957, A1_286958)
  local L2_286959, L3_286960 = A0_286957.show_popup, A0_286957, A1_286958
  local L4_286961 = A1_286958, TRSTR
  local L6_286963 = TRSTR.he_coins, "\n", TRSTR
  local L6_286963, L7_286964 = L6_286963 .. "\n" .. TRSTR["he_coins.descr"], "\n"
  L2_286959(L3_286960, L4_286961, L6_286963)
end

function L12_286912.on_add_gems_MouseButtonClick(A0_286965)
  L5_286905():show()
  local L2_286966 = L5_286905().show
end

function L12_286912.on_add_gems_label_button_MouseButtonClick(A0_286967)
  A0_286967:on_add_gems_MouseButtonClick()
end

function L12_286912.on_close_MouseButtonClick(A0_286968)
  A0_286968:on_window_close_pressed()
end

function L12_286912.create_item(A0_286969, A1_286970, A2_286971)
  local L3_286972, L4_286973 = A2_286971:get_type(), A2_286971
  L4_286973 = L10_286910.get_reward_icon
  L4_286973 = L4_286973(L3_286972)
  if L4_286973 then
    L8_286908(A1_286970, A2_286971, A0_286969)._priority = L13_286913(A2_286971)
    return (L8_286908(A1_286970, A2_286971, A0_286969))
  elseif L3_286972 == L3_286903.reward_type.item then
    L7_286907(A1_286970, A2_286971, A0_286969)._layout = "item_cell"
    L7_286907(A1_286970, A2_286971, A0_286969)._priority = L13_286913(A2_286971)
    return (L7_286907(A1_286970, A2_286971, A0_286969))
  elseif L3_286972 == L3_286903.extra_reward_type.skillpoints then
    local L5_286974 = L9_286909, A1_286970
    local L5_286974, L8_286977 = L5_286974(A1_286970, A2_286971, A0_286969), A1_286970
    L8_286977 = L13_286913
    local L8_286977, L7_286976 = L8_286977(A2_286971), A2_286971
    L5_286974._priority = L8_286977
    return L5_286974
  end
end

function L12_286912.show_popup(A0_286978, A1_286979, A2_286980)
  if not A0_286978.notification_popup then
    local L7_286985 = L11_286911, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/baloon_title.layout", "", A0_286978.root
    local L8_286986 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_286978.root)
    L8_286986 = L8_286986[1]
    L7_286985 = L7_286985(L8_286986)
    A0_286978.notification_popup = L7_286985
  end
  L7_286985 = A0_286978.notification_popup
  L8_286986 = L7_286985
  L7_286985 = L7_286985.show_on_widget
  local L5_286983 = A1_286979, A2_286980
  L7_286985(L8_286986, L5_286983, A2_286980)
  local L6_286984 = A2_286980
end

function L12_286912.on_close(A0_286987)
  if A0_286987.notification_popup then
    A0_286987.notification_popup:close()
  end
  local L1_286988 = L12_286912.baseclass.on_close, A0_286987
  L1_286988(A0_286987)
  local L2_286989 = A0_286987
end

return L12_286912
