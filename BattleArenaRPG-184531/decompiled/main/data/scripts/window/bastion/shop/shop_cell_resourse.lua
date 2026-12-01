local L0_227084 = require, "utils.common"
local L0_227084, L1_227085 = L0_227084("utils.common"), "utils.common"
L1_227085 = require
local L1_227085, L2_227086 = L1_227085("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_227086 = require
local L2_227086, L3_227087 = L2_227086("ui.item_cell"), "ui.item_cell"
L3_227087 = require
local L3_227087, L4_227088 = L3_227087("model.constants"), "model.constants"
L4_227088 = require
local L4_227088, L5_227089 = L4_227088("ui.string"), "ui.string"
L5_227089 = require
local L5_227089, L6_227090 = L5_227089("ui.message_box"), "ui.message_box"
L6_227090 = require
local L6_227090, L7_227091 = L6_227090("client.utils"), "client.utils"
L7_227091 = require
local L7_227091, L8_227092 = L7_227091("client.context"), "client.context"
L8_227092 = require
local L8_227092, L9_227093 = L8_227092("model.commands"), "model.commands"
L9_227093 = require
local L9_227093, L10_227094 = L9_227093("ui.utils"), "ui.utils"
L10_227094 = require
L10_227094 = L10_227094("ui.actions")
local L11_227095 = L0_227084.class, L1_227085
local L11_227095, L12_227096 = L11_227095(L1_227085), L1_227085
L11_227095._layout = "item_cell"

function L12_227096(A0_227097, A1_227098, A2_227099, A3_227100)
  local L6_227102 = L11_227095.baseclass._init, A0_227097, A1_227098, A2_227099
  L6_227102(A0_227097, A1_227098, A2_227099)
  local L7_227103 = A0_227097
  L7_227103 = A2_227099
  L6_227102 = A2_227099.get_def
  L6_227102 = L6_227102(L7_227103)
  A0_227097.def = L6_227102
  L7_227103 = A2_227099
  L6_227102 = A2_227099.get_type
  L6_227102 = L6_227102(L7_227103)
  A0_227097.reward_type = L6_227102
  A0_227097.window = A3_227100
end

L11_227095._init = L12_227096

function L12_227096(A0_227104, A1_227105, A2_227106)
  local L6_227109 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/bastion/shop_" .. A0_227104._layout .. ".layout", "", A1_227105
  local L6_227109, L7_227110 = L6_227109(MyGUI.LayoutManager.getInstancePtr(), "ui/bastion/shop_" .. A0_227104._layout .. ".layout", "", A1_227105), MyGUI.LayoutManager.getInstancePtr()
  L6_227109 = L6_227109[1]
  A0_227104.layout = L6_227109
  L7_227110 = A0_227104
  L6_227109 = A0_227104.fill_layout
  L6_227109(L7_227110, A2_227106)
end

L11_227095.load_layout = L12_227096

function L12_227096(A0_227111, A1_227112)
  local L2_227113 = L11_227095.baseclass.fill_layout, A0_227111
  local L3_227114 = A0_227111, A1_227112
  L2_227113(L3_227114, A1_227112)
  L2_227113 = A0_227111.layout
  L3_227114 = A0_227111.item
  A0_227111.disable_buy = nil
  A0_227111:level_disable_check(A1_227112)
  local L4_227115, L5_227116 = L3_227114:is_out_of_stock(), L3_227114
  L4_227115 = not A0_227111.disable_buy and not L4_227115
  L5_227116 = L3_227087.extra_reward_type
  L5_227116 = L5_227116._tostring
  L5_227116 = L5_227116[A0_227111.reward_type]
  L2_227113:findWidget("name").caption = TRSTR[L5_227116]
  L2_227113.enabled = L4_227115
  local L6_227117 = L2_227113.findWidget, L2_227113, "item_container"
  L6_227117 = L6_227117(L2_227113, "item_container")
  local L7_227118 = L3_227114:get_amount_per_purchase()
  local L12_227123 = L2_227086.resource_cell, L6_227117, {
    resource_name = L5_227116,
    amount = L4_227088.int_to_string(L7_227118),
    disabled = not L4_227115
  }, L4_227088.int_to_string(L7_227118)
  L12_227123(L6_227117, {
    resource_name = L5_227116,
    amount = L4_227088.int_to_string(L7_227118),
    disabled = not L4_227115
  })
  L12_227123 = L6_227117.setUserString
  L12_227123(L6_227117, "create_fireworks", L5_227116)
  L12_227123 = L6_227117.setUserString
  L12_227123(L6_227117, "item_amount", L7_227118)
  L12_227123 = L6_227117.setUserString
  L12_227123(L6_227117, "dnt_destroy", "true")
  L12_227123 = L2_227113.findWidget
  L12_227123 = L12_227123(L2_227113, "price")
  L12_227123.visible = L4_227115
  L12_227123 = L2_227113.findWidget
  L12_227123 = L12_227123(L2_227113, "line_strike")
  L12_227123.visible = L4_227115
  L12_227123 = L2_227113.findWidget
  L12_227123 = L12_227123(L2_227113, "problem_label")
  L12_227123.visible = false
  L12_227123 = A0_227111.disable_buy
  if L12_227123 then
    L12_227123 = TRSTR
    L12_227123 = L12_227123["bastion.shop." .. A0_227111.disable_buy]
    log.debug("shop item disabled by", L12_227123)
    L2_227113:findWidget("problem_label").visible = true
    L2_227113:findWidget("problem_label").caption = L12_227123
  end
  if L4_227115 then
    L12_227123 = A0_227111.fill_price
    local L9_227120 = A0_227111, L2_227113
    local L10_227121 = L2_227113, L3_227114
    L12_227123(L9_227120, L10_227121, L3_227114)
    local L11_227122 = L3_227114
  end
end

L11_227095.fill_layout = L12_227096

function L12_227096(A0_227124, A1_227125)
  A0_227124.disable_buy = nil
  if A0_227124.item:need_pass() then
    local L4_227128 = L7_227091.instance
    local L5_227129, L6_227130 = L7_227091.instance.model.bastion.has_pass, L7_227091.instance.model.bastion
    L5_227129 = L5_227129(L6_227130, L7_227091.instance:server_time())
    if not L5_227129 then
      A0_227124.disable_buy = "need_pass"
    end
  end
  L4_227128 = A0_227124.disable_buy
  if not L4_227128 then
    L4_227128 = A0_227124.item
    L5_227129 = L4_227128
    L4_227128 = L4_227128.is_out_of_stock
    L4_227128 = L4_227128(L5_227129)
    if L4_227128 then
      A0_227124.disable_buy = "sold"
    end
  end
end

L11_227095.level_disable_check = L12_227096

function L12_227096(A0_227131, A1_227132)
  local L2_227133, L3_227134
  L2_227133 = A0_227131.item
  local L3_227134, L7_227138 = L7_227091.instance, nil
  L7_227138 = L3_227134.server_time
  L7_227138 = L7_227138(L3_227134)
  local L5_227136, L6_227137 = L2_227133:get_price()
  local L8_227139 = L4_227088.int_to_string(L5_227136), "#FFFFFF", TRSTR
  local L9_227140 = "#FFFFFF" .. TRSTR["icon_" .. L2_227133:get_currency_name()], L2_227133.can_afford, L2_227133, L7_227138
  if L2_227133:can_afford(L7_227138) then
    L8_227139 = "#FFFFFF" .. L8_227139 .. L9_227140
  else
    L8_227139 = L6_227090.colors.insufficient_dark .. L8_227139 .. L9_227140
  end
  local L10_227141 = L2_227133:can_afford(L7_227138), A1_227132.findWidget, A1_227132, "price"
  local L11_227142 = A1_227132:findWidget("price"), A1_227132.findWidget, A1_227132, "line_strike"
  local L12_227143, L13_227144 = A1_227132:findWidget("line_strike"), A1_227132.findWidget, A1_227132, "action_notification"
  local L13_227144, L14_227145 = L13_227144(A1_227132, "action_notification"), A1_227132
  L12_227143.visible = false
  if L13_227144 then
    L13_227144.visible = false
  end
  L11_227142.caption = L8_227139
end

L11_227095.fill_price = L12_227096

function L12_227096(A0_227146)
  if A0_227146.disable_buy then
    local L1_227147 = A0_227146.item:get_unlock_level()
    if A0_227146.item:get_unlock_level() then
      L1_227147 = L5_227089.show
      local L3_227149 = {
        caption = TRSTR["shop.item_locked"],
        text = TRSTR["bastion.shop.disable_reason"]
      }
      L1_227147(L3_227149)
    end
    L1_227147 = true
    return L1_227147
  end
end

L11_227095.check_item_locked = L12_227096

function L12_227096(A0_227150, A1_227151)
  local L2_227152 = A0_227150:check_item_locked()
  if L2_227152 then
    return
  end
  L2_227152 = L7_227091.instance
  local L3_227153 = L2_227152:server_time()
  if not A0_227150.item:can_afford(L3_227153) then
    local L4_227154 = L10_227094["need_more_" .. A0_227150.item:get_currency_name()]
    L4_227154({
      cost = A0_227150.item:get_price()
    })
    return
  end
  L4_227154 = L8_227092.purchase_item
  L4_227154 = L4_227154({
    item_id = A0_227150.item:get_cell_id(),
    category = A0_227150.item:get_shop():get_category(),
    shop_id = A0_227150.item:get_shop():get_id()
  })
  local L5_227155, L6_227156 = L2_227152.execute_drop, L2_227152, L4_227154
  local L5_227155, L7_227157 = L5_227155(L6_227156, L4_227154), L4_227154
  if L5_227155 then
    L6_227156 = L2_227152.model
    L6_227156 = L6_227156.shop_bastion
    L7_227157 = {"shop"}
    L7_227157.k1 = L6_227156.category
    L6_227090.stat_rewards(L4_227154.rewards, L7_227157)
    local L13_227163 = application.stat.spent, application.stat, {
      currency = L3_227087.currency._tostring[L4_227154.currency],
      amount = L4_227154.spent_currency,
      mechanics = L7_227157,
      value = L2_227152.model.user.resources[L3_227087.currency._tostring[L4_227154.currency]]
    }, L2_227152.model.user.resources, L3_227087.currency._tostring[L4_227154.currency]
    L13_227163(application.stat, {
      currency = L3_227087.currency._tostring[L4_227154.currency],
      amount = L4_227154.spent_currency,
      mechanics = L7_227157,
      value = L2_227152.model.user.resources[L3_227087.currency._tostring[L4_227154.currency]]
    })
    L13_227163 = L9_227093.drop_rewards_widget
    L13_227163(A0_227150.layout:findWidget("item_container"), L5_227155)
    L13_227163 = A1_227151.update_window
    L13_227163(A1_227151)
    local L9_227159 = A1_227151
  end
end

L11_227095.on_click = L12_227096
return L11_227095
