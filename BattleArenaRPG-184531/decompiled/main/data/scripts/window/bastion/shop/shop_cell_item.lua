local L0_226993 = require, "utils.common"
local L0_226993, L1_226994 = L0_226993("utils.common"), "utils.common"
L1_226994 = require
local L1_226994, L2_226995 = L1_226994("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_226995 = require
local L2_226995, L3_226996 = L2_226995("client.utils"), "client.utils"
L3_226996 = require
local L3_226996, L4_226997 = L3_226996("client.context"), "client.context"
L4_226997 = require
local L4_226997, L5_226998 = L4_226997("ui.item_cell"), "ui.item_cell"
L5_226998 = require
local L5_226998, L6_226999 = L5_226998("ui.string"), "ui.string"
L6_226999 = require
local L6_226999, L7_227000 = L6_226999("model.defs"), "model.defs"
L7_227000 = require
local L7_227000, L8_227001 = L7_227000("model.constants"), "model.constants"
L8_227001 = require
local L8_227001, L9_227002 = L8_227001("ui.message_box"), "ui.message_box"
L9_227002 = require
local L9_227002, L10_227003 = L9_227002("ui.actions"), "ui.actions"
L10_227003 = require
local L10_227003, L11_227004 = L10_227003("model.commands"), "model.commands"
L11_227004 = require
L11_227004 = L11_227004("ui.utils")
local L12_227005 = L0_226993.class, L1_226994
local L12_227005, L13_227006 = L12_227005(L1_226994), L1_226994
L12_227005._layout = "item_cell"

function L13_227006(A0_227007, A1_227008, A2_227009, A3_227010)
  local L6_227012 = L12_227005.baseclass._init, A0_227007, A1_227008, A2_227009
  L6_227012(A0_227007, A1_227008, A2_227009)
  local L7_227013 = A0_227007
  L7_227013 = A2_227009
  L6_227012 = A2_227009.get_def
  L6_227012 = L6_227012(L7_227013)
  A0_227007.def = L6_227012
  A0_227007.window = A3_227010
end

L12_227005._init = L13_227006

function L13_227006(A0_227014, A1_227015, A2_227016)
  local L6_227019 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/bastion/shop_" .. A0_227014._layout .. ".layout", "", A1_227015
  local L6_227019, L7_227020 = L6_227019(MyGUI.LayoutManager.getInstancePtr(), "ui/bastion/shop_" .. A0_227014._layout .. ".layout", "", A1_227015), MyGUI.LayoutManager.getInstancePtr()
  L6_227019 = L6_227019[1]
  A0_227014.layout = L6_227019
  L7_227020 = A0_227014
  L6_227019 = A0_227014.fill_layout
  L6_227019(L7_227020, A2_227016)
end

L12_227005.load_layout = L13_227006

function L13_227006(A0_227021, A1_227022)
  local L2_227023 = L12_227005.baseclass.fill_layout, A0_227021
  local L3_227024 = A0_227021, A1_227022
  L2_227023(L3_227024, A1_227022)
  L2_227023 = A0_227021.layout
  L3_227024 = A0_227021.item
  A0_227021.disable_buy = nil
  A0_227021:level_disable_check(A1_227022)
  local L4_227025, L5_227026 = L3_227024:is_out_of_stock(), L3_227024
  L4_227025 = not A0_227021.disable_buy and not L4_227025
  L5_227026 = L2_226995.get_item_name
  L5_227026 = L5_227026(L3_227024:get_id())
  if not L4_227025 then
    L5_227026 = MyGUI.LanguageManager.getOnlyText(L5_227026)
  end
  L2_227023:findWidget("name").caption = L5_227026
  L2_227023.enabled = L4_227025
  local L6_227027, L7_227028 = A0_227021.is_item_usable, A0_227021, L3_227024
  L6_227027 = L4_227025 and L6_227027(L7_227028, L3_227024)
  L7_227028 = L4_227025 and A1_227022.action
  local L8_227029, L9_227030 = L3_227024:get_id(), L3_227024
  L9_227030 = nil
  if L8_227029 and L6_226999.items.by_id[L8_227029] then
    L9_227030 = L6_226999.items.by_id[L8_227029].category == L7_227000.item_category_types.soul_stone or L6_226999.items.by_id[L8_227029].category == L7_227000.item_category_types.common_soul_stone or L6_226999.items.by_id[L8_227029].category == L7_227000.item_category_types.legend_common_soul_stone or L6_226999.items.by_id[L8_227029].category == L7_227000.item_category_types.pet_soul_stone
  end
  local L10_227031 = L2_227023.findWidget, L2_227023, "item_container"
  L10_227031 = L10_227031(L2_227023, "item_container")
  if L9_227030 then
    L10_227031.position = MyGUI.IntPoint(53, L10_227031.position.top)
  end
  local L15_227036 = L4_226997.fill_layout, L10_227031, {
    id = L3_227024:get_id(),
    amount = L3_227024:get_amount_per_purchase(),
    notification = L6_227027,
    action_notification = L7_227028
  }, L3_227024:get_amount_per_purchase()
  L15_227036(L10_227031, {
    id = L3_227024:get_id(),
    amount = L3_227024:get_amount_per_purchase(),
    notification = L6_227027,
    action_notification = L7_227028
  }, not L4_227025)
  L15_227036 = L10_227031.setUserString
  L15_227036(L10_227031, "dnt_destroy", "true")
  L15_227036 = L2_227023.findWidget
  L15_227036 = L15_227036(L2_227023, "price")
  L15_227036.visible = L4_227025
  L15_227036 = L2_227023.findWidget
  L15_227036 = L15_227036(L2_227023, "line_strike")
  L15_227036.visible = L4_227025
  L15_227036 = L2_227023.findWidget
  L15_227036 = L15_227036(L2_227023, "problem_label")
  L15_227036.visible = false
  L15_227036 = A0_227021.disable_buy
  if L15_227036 then
    L15_227036 = TRSTR
    L15_227036 = L15_227036["bastion.shop." .. A0_227021.disable_buy]
    log.debug("shop item disabled by", L15_227036)
    L2_227023:findWidget("problem_label").visible = true
    L2_227023:findWidget("problem_label").caption = L15_227036
  end
  if L4_227025 then
    L15_227036 = A0_227021.fill_price
    local L12_227033 = A0_227021, L2_227023
    local L13_227034 = L2_227023, L3_227024
    L15_227036(L12_227033, L13_227034, L3_227024)
    local L14_227035 = L3_227024
  end
end

L12_227005.fill_layout = L13_227006

function L13_227006(A0_227037, A1_227038)
  local L2_227039 = A0_227037:check_item_locked()
  if L2_227039 then
    return
  end
  L2_227039 = L3_226996.instance
  local L3_227040 = L2_227039:server_time()
  if not A0_227037.item:can_afford(L3_227040) then
    local L4_227041 = L9_227002["need_more_" .. A0_227037.item:get_currency_name()]
    L4_227041({
      cost = A0_227037.item:get_price()
    })
    return
  end
  L4_227041 = L10_227003.purchase_item
  L4_227041 = L4_227041({
    item_id = A0_227037.item:get_cell_id(),
    category = A0_227037.item:get_shop():get_category(),
    shop_id = A0_227037.item:get_shop():get_id()
  })
  local L5_227042, L6_227043 = L2_227039.execute_drop, L2_227039, L4_227041
  local L5_227042, L7_227044 = L5_227042(L6_227043, L4_227041), L4_227041
  if L5_227042 then
    L6_227043 = L2_227039.model
    L6_227043 = L6_227043.shop_bastion
    L7_227044 = {"shop"}
    L7_227044.k1 = L6_227043.category
    L2_226995.stat_rewards(L4_227041.rewards, L7_227044)
    local L13_227050 = application.stat.spent, application.stat, {
      currency = L7_227000.currency._tostring[L4_227041.currency],
      amount = L4_227041.spent_currency,
      mechanics = L7_227044,
      value = L2_227039.model.user.resources[L7_227000.currency._tostring[L4_227041.currency]]
    }, L2_227039.model.user.resources, L7_227000.currency._tostring[L4_227041.currency]
    L13_227050(application.stat, {
      currency = L7_227000.currency._tostring[L4_227041.currency],
      amount = L4_227041.spent_currency,
      mechanics = L7_227044,
      value = L2_227039.model.user.resources[L7_227000.currency._tostring[L4_227041.currency]]
    })
    L13_227050 = L11_227004.drop_rewards_widget
    L13_227050(A0_227037.layout:findWidget("item_container"), L5_227042)
    L13_227050 = A1_227038.update_window
    L13_227050(A1_227038)
    local L9_227046 = A1_227038
  end
end

L12_227005.on_click = L13_227006

function L13_227006(A0_227051)
  local L1_227052, L2_227053 = L3_226996.instance.available.is_reward_will_usable, L3_226996.instance.available, {
    id = A0_227051.def.id
  }
  local L5_227056 = {
    id = A0_227051.def.id
  }, A0_227051.item:get_amount_per_purchase()
  L5_227056.amount = A0_227051.item:get_amount_per_purchase()
  return L1_227052(L2_227053, L5_227056)
end

L12_227005.is_item_usable = L13_227006

function L13_227006(A0_227057, A1_227058)
  A0_227057.disable_buy = nil
  if A0_227057.item:need_pass() then
    local L4_227061 = L3_226996.instance
    local L5_227062, L6_227063 = L3_226996.instance.model.bastion.has_pass, L3_226996.instance.model.bastion
    L5_227062 = L5_227062(L6_227063, L3_226996.instance:server_time())
    if not L5_227062 then
      A0_227057.disable_buy = "need_pass"
    end
  end
  L4_227061 = A0_227057.disable_buy
  if not L4_227061 then
    L4_227061 = A0_227057.item
    L5_227062 = L4_227061
    L4_227061 = L4_227061.is_out_of_stock
    L4_227061 = L4_227061(L5_227062)
    if L4_227061 then
      A0_227057.disable_buy = "sold"
    end
  end
end

L12_227005.level_disable_check = L13_227006

function L13_227006(A0_227064, A1_227065)
  local L2_227066, L3_227067
  L2_227066 = A0_227064.item
  local L3_227067, L7_227071 = L3_226996.instance, nil
  L7_227071 = L3_227067.server_time
  L7_227071 = L7_227071(L3_227067)
  local L5_227069, L6_227070 = L2_227066:get_price()
  local L8_227072 = L5_226998.int_to_string(L5_227069)
  local L9_227073 = L8_227072, "#FFFFFF", TRSTR
  L9_227073 = L9_227073 .. TRSTR["icon_" .. L2_227066:get_currency_name()]
  local L10_227074 = "#FFFFFF" .. TRSTR["icon_" .. L2_227066:get_currency_name()], L2_227066.can_afford, L2_227066, L7_227071
  if L2_227066:can_afford(L7_227071) then
    L8_227072 = "#FFFFFF" .. L8_227072 .. L10_227074
  else
    L8_227072 = L2_226995.colors.insufficient_dark .. L8_227072 .. L10_227074
  end
  local L11_227075 = L2_227066:can_afford(L7_227071), A1_227065.findWidget, A1_227065, "price"
  local L12_227076 = A1_227065:findWidget("price"), A1_227065.findWidget, A1_227065, "line_strike"
  local L13_227077, L14_227078 = A1_227065:findWidget("line_strike"), A1_227065.findWidget, A1_227065, "action_notification"
  local L14_227078, L15_227079 = L14_227078(A1_227065, "action_notification"), A1_227065
  L13_227077.visible = false
  if L14_227078 then
    L14_227078.visible = false
  end
  L12_227076.caption = L8_227072
end

L12_227005.fill_price = L13_227006

function L13_227006(A0_227080)
  if A0_227080.disable_buy then
    local L1_227081 = A0_227080.item:get_unlock_level()
    if A0_227080.item:get_unlock_level() then
      L1_227081 = L8_227001.show
      local L3_227083 = {
        caption = TRSTR["shop.item_locked"],
        text = TRSTR["bastion.shop.disable_reason"]
      }
      L1_227081(L3_227083)
    end
    L1_227081 = true
    return L1_227081
  end
end

L12_227005.check_item_locked = L13_227006
return L12_227005
