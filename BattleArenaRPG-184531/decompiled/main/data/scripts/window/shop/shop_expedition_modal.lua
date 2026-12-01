local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.shop.shop_currency_modal"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)
L11_1.name = "coo_expedition_shop_modal"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2.shop_id = A2_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.refresh_shop
  L3_2 = {}
  L4_2 = A0_2.category
  L3_2.shop = L4_2
  L4_2 = A0_2.shop_id
  L3_2.shop_id = L4_2
  L3_2.paid = A1_2
  return L2_2(L3_2)
end

L11_1.create_refresh_command = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_expedition
  L2_2 = A0_2.shop_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L11_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "add_currency"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_window
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.update_window = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_label
  L2_2(L3_2)
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "refresh_label"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.lost_time
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  if 0 < L4_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["shop.lost_time"]
    L6_2 = L9_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L2_2.caption = L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2["shop.lost_time"]
    L6_2 = L9_1.timediff_tostring
    L7_2 = 0
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L2_2.caption = L5_2
  end
end

L11_1.setup_label = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.setup_window
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_label
  L1_2(L2_2)
end

L11_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.on_add_currency_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.on_resource_panel_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.config
  L2_2 = L2_2.level
  if A1_2 > L2_2 then
    L3_2 = "need_expedition_level"
    return L3_2
  end
end

L11_1.level_disable_check = L12_1
return L11_1
