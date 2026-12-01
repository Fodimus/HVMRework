local L0_288149, L8_288157 = require, "utils.common"
L0_288149 = L0_288149(L8_288157)
L8_288157 = require
local L8_288157, L2_288151 = L8_288157("client.utils"), "client.utils"
L2_288151 = require
local L2_288151, L3_288152 = L2_288151("ui.string"), "ui.string"
L3_288152 = require
local L3_288152, L4_288153 = L3_288152("ui.message_box"), "ui.message_box"
L4_288153 = require
local L4_288153, L5_288154 = L4_288153("client.context"), "client.context"
L5_288154 = require
local L5_288154, L6_288155 = L5_288154("ui.utils"), "ui.utils"
L6_288155 = require
L6_288155 = L6_288155("ui.actions")
local L7_288156 = L0_288149.class()

function L7_288156._init(A0_288158, A1_288159, A2_288160, A3_288161, A4_288162)
  A0_288158._def = A2_288160
  A0_288158.slot_idx = A1_288159
  A0_288158.parent = A3_288161
  A0_288158:set_parernt_property()
  local L5_288163, L6_288164 = A0_288158:check_item_locked(), A0_288158
  A0_288158._available = L5_288163
  A0_288158._item = A4_288162
end

function L7_288156.set_parernt_property(A0_288165)
  A0_288165.season_id = A0_288165.parent.season_id
end

function L7_288156.get_model(A0_288166)
  do return A0_288166.parent:get_model() end
  local L2_288167 = A0_288166.parent.get_model
end

function L7_288156.update_data(A0_288168)
  A0_288168:fill_layout()
end

function L7_288156.load_layout(A0_288169, A1_288170)
  local L4_288172 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/shop/simple_cell/" .. A0_288169._layout .. ".layout", ""
  local L5_288173 = MyGUI.LayoutManager.getInstancePtr(), "ui/shop/simple_cell/" .. A0_288169._layout .. ".layout", "", A1_288170
  local L4_288172, L6_288174 = L4_288172(L5_288173, "ui/shop/simple_cell/" .. A0_288169._layout .. ".layout", "", A1_288170), "ui/shop/simple_cell/" .. A0_288169._layout .. ".layout"
  L4_288172 = L4_288172[1]
  A0_288169.layout = L4_288172
  L5_288173 = A0_288169
  L4_288172 = A0_288169.fill_layout
  L4_288172(L5_288173)
end

function L7_288156.fill_layout(A0_288175)
  local L1_288176 = A0_288175.layout.findWidget, A0_288175.layout, "reamans_count"
  L1_288176 = L1_288176(A0_288175.layout, "reamans_count")
  if L1_288176 then
    L1_288176.visible = A0_288175._available
  end
  if A0_288175._def.max and L1_288176 and A0_288175._def.max > A0_288175.parent:get_buy_count(A0_288175.slot_idx) then
    local L6_288181 = A0_288175._def.max, A0_288175.parent:get_buy_count(A0_288175.slot_idx), L0_288149.format, {
      TRSTR["shop.remain_count"],
      count = A0_288175._def.max - A0_288175.parent:get_buy_count(A0_288175.slot_idx)
    }, TRSTR["shop.remain_count"], A0_288175._def.max - A0_288175.parent:get_buy_count(A0_288175.slot_idx)
    local L7_288182 = A0_288175.parent:get_buy_count(A0_288175.slot_idx)
    L1_288176.caption = L0_288149.format({
      TRSTR["shop.remain_count"],
      count = A0_288175._def.max - A0_288175.parent:get_buy_count(A0_288175.slot_idx)
    })
  end
  L6_288181 = A0_288175.layout
  L7_288182 = L6_288181
  L6_288181 = L6_288181.findWidget
  L6_288181 = L6_288181(L7_288182, "item_fade")
  if L6_288181 then
    L7_288182 = A0_288175._available
    L7_288182 = not L7_288182
    L6_288181.visible = L7_288182
    L7_288182 = L6_288181.eventMouseButtonClick
    local L4_288179 = L6_288181, function(A0_288183)
      A0_288175:fade_click()
      local L2_288184 = A0_288175.fade_click
    end
    L7_288182(L4_288179, function(A0_288183)
      A0_288175:fade_click()
      local L2_288184 = A0_288175.fade_click
    end)
  end
end

function L7_288156.fade_click(A0_288185)
  local L1_288186 = A0_288185:get_lock_text()
  if L1_288186 and A0_288185.parent.show_popup then
    local L3_288187 = A0_288185.parent.show_popup, A0_288185.parent, A0_288185.layout
    local L4_288188 = A0_288185.parent, A0_288185.layout, L1_288186
    L3_288187(L4_288188, A0_288185.layout, L1_288186)
    local L5_288189 = A0_288185.layout
  end
end

function L7_288156.get_currency_name(A0_288190)
  local L1_288191
  L1_288191 = A0_288190.parent
  L1_288191 = L1_288191.currency_name
  return L1_288191
end

function L7_288156.get_price(A0_288192)
  local L2_288193 = A0_288192.parent.get_price, A0_288192.parent, A0_288192._def
  do return L2_288193(A0_288192.parent, A0_288192._def) end
  local L3_288194 = A0_288192.parent
end

function L7_288156.fill_price(A0_288195, A1_288196)
  local L2_288197, L3_288198 = A0_288195:get_price(), A0_288195
  L3_288198 = L2_288151.int_to_string
  L3_288198 = L3_288198(L2_288197)
  local L4_288199 = "#FFFFFF", TRSTR
  L4_288199 = L4_288199 .. TRSTR["icon_" .. A0_288195:get_currency_name()]
  local L5_288200 = A0_288195:can_afford()
  if L5_288200 then
    L3_288198 = "#FFFFFF" .. L3_288198 .. L4_288199
  else
    L3_288198 = L1_288150.colors.insufficient_dark .. L3_288198 .. L4_288199
  end
  local L6_288201 = A1_288196.findWidget, A1_288196, "price"
  L6_288201 = L6_288201(A1_288196, "price")
  local L7_288202, L8_288203 = A1_288196.findWidget, A1_288196, "line_strike"
  local L7_288202, L9_288204 = L7_288202(L8_288203, "line_strike"), "line_strike"
  if L7_288202 then
    L7_288202.visible = false
  end
  L6_288201.caption = L3_288198
end

function L7_288156.check_sp_locked(A0_288205)
  do return A0_288205.parent:check_item_locked() end
  local L2_288206 = A0_288205.parent.check_item_locked
end

function L7_288156.check_item_locked(A0_288207)
  local L1_288208 = A0_288207:check_sp_locked()
  if not L1_288208 then
    L1_288208 = false
    return L1_288208
  end
  L1_288208 = A0_288207._def
  L1_288208 = L1_288208.max
  if L1_288208 then
    L1_288208 = A0_288207._def
    L1_288208 = L1_288208.max
    local L2_288209, L3_288210 = A0_288207.parent.get_buy_count, A0_288207.parent, A0_288207.slot_idx
    local L2_288209, L4_288211 = L2_288209(L3_288210, A0_288207.slot_idx), A0_288207.slot_idx
    L3_288210 = L1_288208 > L2_288209
    return L3_288210
  end
  L1_288208 = true
  return L1_288208
end

function L7_288156.can_afford(A0_288212)
  local L4_288216 = A0_288212.parent.item_can_afford
  if L4_288216 then
    L4_288216 = A0_288212.parent
    L4_288216 = L4_288216.item_can_afford
    return L4_288216(L4_288216, A0_288212)
  end
  L4_288216 = A0_288212.get_price
  L4_288216 = L4_288216(A0_288212)
  local L2_288214, L3_288215 = A0_288212:get_currency_name(), A0_288212
  L3_288215 = L4_288153.instance
  L3_288215 = L3_288215.model
  L3_288215 = L3_288215.user
  L3_288215 = L3_288215.resources
  L3_288215 = L3_288215[L2_288214]
  return L4_288216 <= L3_288215
end

function L7_288156.get_lock_text(A0_288217)
  if A0_288217.parent.get_item_lock_text then
    local L2_288218 = A0_288217.parent.get_item_lock_text, A0_288217.parent, A0_288217
    do return L2_288218(A0_288217.parent, A0_288217) end
    local L3_288219 = A0_288217.parent
  end
end

function L7_288156.set_problem_lb(A0_288220)
  local L1_288221 = A0_288220.layout.findWidget, A0_288220.layout, "problem_label"
  L1_288221 = L1_288221(A0_288220.layout, "problem_label")
  local L2_288222, L3_288223 = A0_288220:get_lock_text(), A0_288220
  if L1_288221 and L2_288222 then
    L1_288221.caption = L2_288222
  end
end

function L7_288156.on_click(A0_288224)
  if not A0_288224:check_item_locked() then
    return
  end
  if not A0_288224:can_afford() then
    return
  end
  local L1_288225, L2_288226 = A0_288224.parent.buy_sale_item, A0_288224.parent, A0_288224
  L1_288225, L2_288226 = L1_288225(L2_288226, A0_288224)
  if L1_288225 then
    local L5_288229 = A0_288224.drop_reward, A0_288224, L1_288225, L2_288226
    L5_288229(A0_288224, L1_288225, L2_288226)
    local L6_288230 = A0_288224
    L5_288229 = A0_288224.parent
    L6_288230 = L5_288229
    L5_288229 = L5_288229.update_window
    L5_288229(L6_288230)
  end
end

function L7_288156.drop_reward(A0_288231, A1_288232, A2_288233)
  local L3_288234, L4_288235 = A0_288231.layout.findWidget, A0_288231.layout, "item_container"
  L3_288234 = L3_288234(L4_288235, "item_container")
  if L3_288234 then
    L4_288235 = L5_288154.drop_rewards_widget
    local L5_288236 = L3_288234, A1_288232
    L4_288235(L5_288236, A1_288232)
    local L6_288237 = A1_288232
  end
end

function L7_288156.create_purchase_window(A0_288238)
  local L3_288241, L4_288242 = A0_288238._item, nil
  if not A0_288238._item then
    L3_288241 = false
    L4_288242 = nil
    return L3_288241, L4_288242
  end
  L3_288241 = require
  L4_288242 = "window.shop.simple_cell.shop_purchase_modal"
  L3_288241 = L3_288241(L4_288242)
  L4_288242 = false
  local L5_288243, L6_288244 = L3_288241, A0_288238._item
  L5_288243, L6_288244 = L5_288243(L6_288244, A0_288238.parent:get_shop_model())
  return L4_288242, L5_288243, L6_288244, L5_288243(L6_288244, A0_288238.parent:get_shop_model())
end

return L7_288156
