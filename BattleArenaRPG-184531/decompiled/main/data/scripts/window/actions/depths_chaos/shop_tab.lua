local L0_203966 = require, "utils.common"
local L0_203966, L1_203967 = L0_203966("utils.common"), "utils.common"
L1_203967 = require
local L1_203967, L2_203968 = L1_203967("client.context"), "client.context"
L2_203968 = require
local L2_203968, L3_203969 = L2_203968("utils.time"), "utils.time"
L3_203969 = require
local L3_203969, L4_203970 = L3_203969("model.constants"), "model.constants"
L4_203970 = require
local L4_203970, L5_203971 = L4_203970("ui.actions"), "ui.actions"
L5_203971 = require
L5_203971 = L5_203971("window.actions.depths_chaos.season_shop_tab")
local L6_203972 = L0_203966.class, L5_203971
local L6_203972, L7_203973 = L6_203972(L5_203971), L5_203971
L6_203972.name = "depths_chaos_shop_tab"

function L7_203973(A0_203974, A1_203975)
  local L3_203976 = L6_203972.baseclass._init, A0_203974, A1_203975
  local L4_203977 = A0_203974, A1_203975, "ui/shop/depths_chaos_shop_tab.layout"
  L3_203976(L4_203977, A1_203975, "ui/shop/depths_chaos_shop_tab.layout")
  local L5_203978 = A1_203975
  A0_203974.category = "depths_chaos"
end

L6_203972._init = L7_203973

function L7_203973(A0_203979, ...)
  if not A0_203979.container then
    A0_203979.container = A0_203979.window.root:findWidget("window_content")
    A0_203979.thread = A0_203979.window.thread
  end
  L6_203972.baseclass.on_show(A0_203979, ...)
  A0_203979.container.visible = true
  A0_203979.window.root:findWidget("refresh_panel").visible = true
  A0_203979.window.root:findWidget("refresh").visible = true
  A0_203979.window.root:findWidget("add_gems_label_button").visible = true
  A0_203979.window.root:findWidget("add_coins_panel").visible = true
  A0_203979.window.root:findWidget("add_coins2_panel").visible = true
  local L3_203982 = A0_203979.window.root:findWidget("add_souls_panel")
  L3_203982.visible = false
  L3_203982 = A0_203979.update_tab_content
  L3_203982(A0_203979)
  local L2_203981 = A0_203979
end

L6_203972.on_show = L7_203973

function L7_203973(A0_203983)
  local L1_203984
  L1_203984 = L1_203967.instance
  L1_203984 = L1_203984.model
  L1_203984 = L1_203984.shop_depths_chaos
  return L1_203984
end

L6_203972.get_model = L7_203973

function L7_203973(A0_203985)
  local L1_203986
  L1_203986 = L1_203967.instance
  local L2_203987 = A0_203985:get_model()
  local L3_203988 = L1_203986:server_time()
  local L4_203989, L5_203990 = L2_203987:get_next_refresh_time(), L2_203987
  L5_203990 = L2_203968.timestamp_to_time
  local L5_203990, L6_203991 = L5_203990(L4_203989 + application.app.UTCOffset), L4_203989 + application.app.UTCOffset
  L6_203991 = L2_203968.timestamp_to_time
  local L6_203991, L7_203992 = L6_203991(L3_203988 + application.app.UTCOffset), L3_203988 + application.app.UTCOffset
  L7_203992 = L5_203990.minutes
  if L7_203992 < 10 then
    local L8_203993 = "0", L7_203992
    L7_203992 = L8_203993 .. L7_203992
  end
  L8_203993 = TRSTR
  L8_203993 = L8_203993["shop.today"]
  if L6_203991.day_of_week ~= L5_203990.day_of_week then
    L8_203993 = TRSTR["shop.tomorrow"]
  end
  local L12_203997 = A0_203985.window.root:findWidget("refresh_label")
  local L13_203998 = L0_203966.format
  L13_203998 = L13_203998({
    TRSTR["shop.refresh_at_format"],
    day = L8_203993,
    hh = L5_203990.hours,
    mm = L7_203992
  })
  L12_203997.caption = L13_203998
  L13_203998 = A0_203985
  L12_203997 = A0_203985.setup_refresh
  L12_203997(L13_203998)
end

L6_203972.setup_window = L7_203973

function L7_203973(A0_203999)
  local L1_204000
  L1_204000 = L1_203967.instance
  local L2_204001 = L1_204000:server_time()
  local L3_204002 = A0_203999:get_model()
  local L4_204003 = A0_203999.window.root.findWidget, A0_203999.window.root, "refresh"
  L4_204003 = L4_204003(A0_203999.window.root, "refresh")
  local L5_204004, L6_204005 = L3_204002.get_paid_reset_price, L3_204002, L2_204001
  L5_204004, L6_204005 = L5_204004(L6_204005, L2_204001)
  local L7_204006, L8_204007 = L3_204002.paid_reset_available, L3_204002, L2_204001
  local L7_204006, L8_204007, L9_204008 = L7_204006(L8_204007, L2_204001)
  L9_204008 = L0_203966.format
  local L11_204010 = {L14_204013, price = L5_204004}
  local L14_204013 = TRSTR["shop.refresh_for"], TRSTR, "icon_" .. L3_203969.currency._tostring[L6_204005]
  L11_204010.currency = TRSTR["icon_" .. L3_203969.currency._tostring[L6_204005]]
  L9_204008 = L9_204008(L11_204010)
  L4_204003.caption = L9_204008
  L4_204003.stateSelected = L7_204006
  L4_204003.enabled = true
end

L6_203972.setup_refresh = L7_203973

function L7_203973(A0_204014, A1_204015)
  local L2_204016, L3_204017 = application.stat.send_event, application.stat, "spent"
  local L4_204018 = "spent", {
    mechanics = A0_204014.category,
    k1 = "refresh_shop",
    type = A1_204015.currency,
    count = A1_204015.spent_currency
  }
  local L7_204021 = {
    mechanics = A0_204014.category,
    k1 = "refresh_shop",
    type = A1_204015.currency,
    count = A1_204015.spent_currency
  }, L1_203967.instance.model.user.resources[A1_204015.currency]
  L7_204021.value = L1_203967.instance.model.user.resources[A1_204015.currency]
  L2_204016(L3_204017, L4_204018, L7_204021)
end

L6_203972.send_refresh_stat = L7_203973

function L7_203973(A0_204022, A1_204023)
  local L2_204024
  L2_204024 = L1_203967.instance
  local L3_204025 = A0_204022:get_model()
  local L4_204026 = L2_204024:server_time()
  local L5_204027, L6_204028 = L3_204025.get_paid_reset_price, L3_204025, L4_204026
  local L5_204027, L6_204028, L7_204029 = L5_204027(L6_204028, L4_204026)
  L7_204029 = L3_203969.currency
  L7_204029 = L7_204029._tostring
  L7_204029 = L7_204029[L6_204028]
  local L8_204030, L9_204031 = L3_204025.paid_reset_available, L3_204025, L4_204026
  local L8_204030, L9_204031, L10_204032 = L8_204030(L9_204031, L4_204026)
  if not L8_204030 then
    if L9_204031 and 0 < L9_204031 then
      L10_204032 = L4_203970.need_vip_level
      local L14_204036 = {}
      L14_204036.text = L0_203966.format({
        TRSTR["chest_info.NOT_ENOUGH_VIP_format"],
        level = L9_204031
      })
      L10_204032(L14_204036)
    end
    return
  end
  L10_204032 = L2_204024.model
  L10_204032 = L10_204032.user
  L10_204032 = L10_204032.resources
  L10_204032 = L10_204032[L7_204029]
  if L5_204027 > L10_204032 then
    L14_204036 = "need_more_"
    L14_204036 = L14_204036 .. L7_204029
    L4_203970[L14_204036]({cost = L5_204027})
    return
  end
  L14_204036 = A0_204022.window
  L14_204036 = L14_204036.root
  L14_204036 = L14_204036.findWidget
  L14_204036 = L14_204036(L14_204036, "refresh")
  L14_204036.enabled = false
  L14_204036 = A0_204022.animate_refresh_items
  local L12_204034 = A0_204022, true
  L14_204036(L12_204034, true)
  local L13_204035 = true
end

L6_203972.do_refresh = L7_203973
return L6_203972
