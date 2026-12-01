local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.shop.shop_currency_modal"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "guild_expedition_shop_modal"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/shop/currency_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.container = "_Main"
  L3_2.layout = "ui/shop/shop_guild_expedition.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.refresh_shop
  L3_2 = {}
  L4_2 = A0_2.category
  L3_2.shop = L4_2
  L3_2.paid = A1_2
  return L2_2(L3_2)
end

L4_1.create_refresh_command = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_guild_expedition
  return L1_2
end

L4_1.get_model = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.need_refresh
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.animate_refresh_items
    L2_2(L3_2)
  end
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "refresh_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["guild.shop_guild_expedition.refresh"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_refresh
  L1_2(L2_2)
end

L4_1.setup_window = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L4_1.on_close_MouseButtonClick = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.on_resource_panel_MouseButtonClick = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.config
  L2_2 = L2_2.level
  if A1_2 > L2_2 then
    L2_2 = "need_expedition_level"
    return L2_2
  end
end

L4_1.level_disable_check = L5_1
return L4_1
