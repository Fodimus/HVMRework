local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.chest.chest_opening_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L9_1
L10_1 = L10_1(L11_1)
L10_1.name = "shop_chest_opening"

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/chests/currency_opening_window.layout"
  A0_2.mechanics = "shop_chest"
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L3_2 = L3_2 + 282
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L4_2 = L4_2 + 90
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "more_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L10_1.prepare_gui = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L1_2.gold = "add_gold_label_button"
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
  L1_2 = A0_2.data
  L1_2 = L1_2.resource_name
  if L1_2 ~= "gold" then
    L1_2 = A0_2.data
    L1_2 = L1_2.resource_name
    if L1_2 ~= "skin_coins" then
      L1_2 = A0_2.money_widgets
      L2_2 = A0_2.data
      L2_2 = L2_2.resource_name
      L1_2[L2_2] = "currency_label_root"
  end
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "currency_label_root"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L10_1.prepare_money_widgets = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.data
  L1_2 = L1_2.price
  A0_2.price = L1_2
  L1_2 = L3_1.currency
  L1_2 = L1_2._tostring
  L2_2 = A0_2.data
  L2_2 = L2_2.currency
  L1_2 = L1_2[L2_2]
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.price
  if L2_2 < L3_2 then
    L3_2 = L5_1.colors
    L3_2 = L3_2.insufficient
    if L3_2 then
      goto lbl_22
    end
  end
  L3_2 = ""
  ::lbl_22::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "price_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["chests.for"]
  L6_2 = " "
  L7_2 = L3_2
  L8_2 = L7_1.int_to_string
  L9_2 = A0_2.price
  L8_2 = L8_2(L9_2)
  L9_2 = "#ffffff"
  L10_2 = TRSTR
  L11_2 = "icon_"
  L12_2 = L3_1.currency
  L12_2 = L12_2._tostring
  L13_2 = A0_2.data
  L13_2 = L13_2.currency
  L12_2 = L12_2[L13_2]
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
  L4_2.caption = L5_2
end

L10_1.update_price = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.open_shop_chest
  L2_2 = {}
  L3_2 = A0_2.data
  L3_2 = L3_2.chest_num
  L2_2.chest_num = L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.resource_name
  L2_2.type = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L4_2 = L1_2
  L5_2 = {}
  L6_2 = L1_2.rewards
  L5_2[1] = L6_2
  return L3_2, L4_2, L5_2
end

L10_1.open_chest = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  while true do
    L3_2 = L2_1.vip_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      break
    end
    L4_2 = L3_2.shop_chest_max_buy
    L4_2 = L4_2.by_chest_type
    L5_2 = A0_2.data
    L5_2 = L5_2.type
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.max_buy
      if L5_2 then
        goto lbl_18
      end
    end
    L5_2 = -1
    ::lbl_18::
    if L5_2 == -1 or A1_2 < L5_2 then
      return L2_2
    end
    L2_2 = L2_2 + 1
  end
  return
end

L10_1.get_vip_level = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.chest_types
  L2_2 = L2_2.by_type
  L3_2 = A0_2.data
  L3_2 = L3_2.type
  L2_2 = L2_2[L3_2]
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.shop_chests
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_max
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.taken_today
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L4_2 - L5_2
  if L5_2 == 0 then
    L7_2 = A0_2
    L6_2 = A0_2.get_vip_level
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L8_1.need_vip_level
      L8_2 = {}
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["chest_info.NOT_ENOUGH_VIP_format"]
      L10_2.level = L6_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L8_2.text = L9_2
      L7_2(L8_2)
    else
      L7_2 = L6_1.show
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["vip.no_more_attempts"]
      L8_2.text = L9_2
      L7_2(L8_2)
    end
    return
  end
  L6_2 = L10_1.baseclass
  L6_2 = L6_2.check_available
  L7_2 = A0_2
  return L6_2(L7_2)
end

L10_1.check_available = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.data
  L1_2 = L1_2.type
  L2_2 = string
  L2_2 = L2_2.find
  L3_2 = L1_2
  L4_2 = "arena"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.first_donate_bonus
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.bonus_is_active
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L10_1.check_bonus = L11_1
return L10_1
