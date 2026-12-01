local L0_212130 = require, "utils.common"
local L0_212130, L1_212131 = L0_212130("utils.common"), "utils.common"
L1_212131 = require
local L1_212131, L2_212132 = L1_212131("window.actions.hero_event.shop_cell_item"), "window.actions.hero_event.shop_cell_item"
L2_212132 = require
local L2_212132, L3_212133 = L2_212132("ui.item_cell"), "ui.item_cell"
L3_212133 = require
local L3_212133, L4_212134 = L3_212133("model.constants"), "model.constants"
L4_212134 = require
local L4_212134, L5_212135 = L4_212134("ui.string"), "ui.string"
L5_212135 = require
L5_212135 = L5_212135("client.utils")
local L6_212136 = L0_212130.class, L1_212131
local L6_212136, L7_212137 = L6_212136(L1_212131), L1_212131
L6_212136._layout = "item_cell"

function L7_212137(A0_212138, A1_212139, A2_212140, A3_212141)
  local L6_212143 = L6_212136.baseclass._init, A0_212138, A1_212139, A2_212140
  local L7_212144 = A0_212138, A1_212139, A2_212140, A3_212141
  L6_212143(L7_212144, A1_212139, A2_212140, A3_212141)
  local L8_212145 = A1_212139
  L7_212144 = A2_212140
  L6_212143 = A2_212140.get_type
  L6_212143 = L6_212143(L7_212144)
  A0_212138.reward_type = L6_212143
end

L6_212136._init = L7_212137

function L7_212137(A0_212146, A1_212147)
  local L2_212148 = L6_212136.baseclass.baseclass.fill_layout, A0_212146
  local L3_212149 = A0_212146, A1_212147
  L2_212148(L3_212149, A1_212147)
  L2_212148 = A0_212146.layout
  L3_212149 = A0_212146.item
  A0_212146.disable_buy = nil
  local L4_212150 = L2_212148.findWidget, L2_212148, "problem_label"
  L4_212150 = L4_212150(L2_212148, "problem_label")
  A0_212146:level_disable_check(A1_212147)
  local L5_212151, L6_212152 = L3_212149:is_out_of_stock(), L3_212149
  L5_212151 = not A0_212146.disable_buy and not L5_212151
  L6_212152 = L3_212133.extra_reward_type
  L6_212152 = L6_212152._tostring
  L6_212152 = L6_212152[A0_212146.reward_type]
  L2_212148.enabled = L5_212151
  local L7_212153 = L2_212148.findWidget, L2_212148, "item_container"
  L7_212153 = L7_212153(L2_212148, "item_container")
  local L8_212154 = L3_212149:get_amount_per_purchase()
  local L13_212159 = L2_212132.resource_cell, L7_212153, {
    resource_name = L6_212152,
    amount = L4_212134.int_to_string(L8_212154),
    disabled = not L5_212151
  }, L4_212134.int_to_string(L8_212154)
  L13_212159(L7_212153, {
    resource_name = L6_212152,
    amount = L4_212134.int_to_string(L8_212154),
    disabled = not L5_212151
  })
  L13_212159 = L7_212153.setUserString
  L13_212159(L7_212153, "create_fireworks", L6_212152)
  L13_212159 = L7_212153.setUserString
  L13_212159(L7_212153, "item_amount", L8_212154)
  L13_212159 = L7_212153.setUserString
  L13_212159(L7_212153, "dnt_destroy", "true")
  L13_212159 = L2_212148.findWidget
  L13_212159 = L13_212159(L2_212148, "price")
  L13_212159.visible = L5_212151
  L13_212159 = L2_212148.findWidget
  L13_212159 = L13_212159(L2_212148, "line_strike")
  L13_212159.visible = L5_212151
  L4_212150.visible = false
  L13_212159 = string
  L13_212159 = L13_212159.find
  L13_212159 = L13_212159(L6_212152, "elemental_stone")
  if L13_212159 then
    L13_212159 = A0_212146.def
    if L13_212159 then
      L13_212159 = A0_212146.def
      L13_212159 = L13_212159.quality
      if L13_212159 then
        L13_212159 = A0_212146.def
        L13_212159 = L13_212159.quality
        L6_212152 = L5_212135.get_elemental_stone_name(L13_212159)
    end
    else
      L13_212159 = string
      L13_212159 = L13_212159.match
      L13_212159 = L13_212159(L6_212152, "^elemental_stone_([%w_]+)")
      L6_212152 = L5_212135.get_elemental_stone_name((tonumber(L13_212159)))
    end
  end
  L13_212159 = L2_212148.findWidget
  L13_212159 = L13_212159(L2_212148, "name")
  L13_212159.caption = TRSTR[L6_212152]
  L13_212159 = A0_212146.disable_buy
  if L13_212159 then
    L13_212159 = L4_212150.changeWidgetSkin
    L13_212159(L4_212150, "nx_label_h4_ol")
    L13_212159 = L4_212150.setProperty
    L13_212159(L4_212150, "TextColour", "#ffe21d")
    L13_212159 = L4_212150.setProperty
    L13_212159(L4_212150, "TextOutlineColour", "#382c18")
    L13_212159 = L4_212150.setProperty
    L13_212159(L4_212150, "WordWrap", "true")
    L13_212159 = A0_212146.get_disable_text
    L13_212159 = L13_212159(A0_212146)
    L4_212150.visible = true
    L4_212150.caption = L13_212159
  end
  L13_212159 = A0_212146.check_remains_count
  L13_212159(A0_212146, L5_212151)
  if L5_212151 then
    L13_212159 = A0_212146.fill_price
    local L10_212156 = A0_212146, L2_212148
    local L11_212157 = L2_212148, L3_212149
    L13_212159(L10_212156, L11_212157, L3_212149)
    local L12_212158 = L3_212149
  end
end

L6_212136.fill_layout = L7_212137
return L6_212136
