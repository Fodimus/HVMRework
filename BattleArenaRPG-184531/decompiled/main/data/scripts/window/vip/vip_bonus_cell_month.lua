local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.daily_gift_drop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "window.vip.vip_cell"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = "bonus_month_"
  L2_2 = A0_2.id
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L7_1.get_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = L7_1.get_id
  L5_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  A0_2.def = A1_2
  A0_2.height = 150
  A0_2.layout = "ui/vip_shop/bonus_month_cell.layout"
  L2_2 = A1_2.product_id
  L2_2 = L2_2 == 0
  A0_2.free = L2_2
  L2_2 = {}
  A0_2._widget_name_by_id = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = false
  L4_2 = A0_2._lock_update
  if not L4_2 then
    L4_2 = A1_2.model
    L4_2 = L4_2.pair_chests
    L5_2 = A0_2.def
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2
    L4_2 = L4_2.is_available_to_get_now
    L6_2 = A2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2.available
    if L4_2 == L6_2 then
      L6_2 = A0_2.disabled_reason
      if L5_2 == L6_2 then
        goto lbl_22
      end
    end
    A0_2.available = L4_2
    A0_2.disabled_reason = L5_2
    L3_2 = true
  end
  ::lbl_22::
  L4_2 = L3_2 or L4_2
  if not L3_2 then
    L4_2 = L7_1.baseclass
    L4_2 = L4_2.update
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
  end
  return L4_2
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.pair_chests
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league_level
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  A0_2.league = L5_2
  L6_2 = L3_2.level
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L6_2 + 1
  L9_2 = A0_2.def
  L9_2 = L9_2.level
  L9_2 = #L9_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.chest_level = L7_2
  L8_2 = L3_2
  L7_2 = L3_2.is_available_to_get_now
  L9_2 = A2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  A0_2.disabled_reason = L8_2
  A0_2.available = L7_2
end

L7_1.update_data = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L3_1.donate_type
  L1_2 = L1_2.month
  return L1_2
end

L7_1.get_donate_type = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L7_1.get_gems = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_data
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L1_2.ds
  L3_2 = L3_2.pair_chests
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_quantums_configuration
  L5_2 = A0_2.chest_level
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "element_bg"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.multistate = 0
  L6_2.selected = false
  L7_2 = A0_2.chest_level
  L7_2 = L7_2 + 2
  L7_2 = L7_2 * 10
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "hot_count"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = "+"
  L10_2 = L7_2
  L11_2 = "%"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "bonus_level"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["month_bonus_chest.level"]
  L12_2 = A0_2.chest_level
  L10_2.level = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "chest_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/purchase_icons/ng_icon_bonus_chest.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.image = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "stones_count"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = "x"
  L10_2 = L3_2 - L5_2
  L10_2 = L4_2 * L10_2
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "item_container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_1.fill_layout
  L10_2 = L8_2
  L11_2 = L4_1.units
  L11_2 = L11_2.by_id
  L12_2 = L5_1.get_month_hero
  L13_2 = L1_2
  L14_2 = L2_2
  L12_2 = L12_2(L13_2, L14_2)
  L11_2 = L11_2[L12_2]
  L11_2 = L11_2.soul_stone
  L12_2 = false
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "hero_count"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "x"
  L11_2 = L4_2 * L5_2
  L10_2 = L10_2 .. L11_2
  L9_2.caption = L10_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_key_panel
  L9_2(L10_2)
  L9_2 = L1_1.timestamp_to_time
  L10_2 = L1_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.stats
  L10_2 = L10_2.tz
  L10_2 = L2_2 + L10_2
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2.month
  L11_2 = A0_2
  L10_2 = A0_2.check_chest_unlock
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.disabled_reason
  L11_2 = L11_2 == "count"
  if L10_2 or L11_2 then
    L12_2 = 2
    if L12_2 then
      goto lbl_115
    end
  end
  L12_2 = 0
  ::lbl_115::
  L6_2.multistate = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "price_tb"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_2 or L13_2
  if L10_2 then
    L13_2 = not L11_2
  end
  L12_2.visible = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "price_tb"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.available
  L12_2.enabled = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "notification"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_2 or L13_2
  if L10_2 then
    L13_2 = A0_2.available
  end
  L12_2.visible = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "key_panel"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = not L10_2
  L12_2.visible = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "completed"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = L11_2
  if L11_2 then
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "purchase_left"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2["month_bonus_chest.collect"]
    L12_2.caption = L13_2
  elseif L10_2 then
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "purchase_left"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2["month_bonus_chest.available"]
    L12_2.caption = L13_2
  else
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "purchase_left"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["month_bonus_chest.descr"]
    L16_2 = TRSTR
    L17_2 = "common.month."
    L18_2 = tostring
    L19_2 = L9_2
    L18_2 = L18_2(L19_2)
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L14_2.month = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L12_2.caption = L13_2
  end
end

L7_1.fill_layout = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.ds
  L1_2 = L1_2.pair_chests
  L2_2 = L1_2
  L1_2 = L1_2.chest_ids
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L4_1.pair_chests
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.product_id
    if L9_2 ~= 0 then
      L9_2 = "icon_key_"
      L10_2 = L2_2
      L9_2 = L9_2 .. L10_2
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = application
        L11_2 = L11_2.resources
        L12_2 = L11_2
        L11_2 = L11_2.GetDelayedImage
        L13_2 = "gamedata/art/purchase_icons/ng_"
        L14_2 = L9_2
        L15_2 = ".nxi"
        L13_2 = L13_2 .. L14_2 .. L15_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.image = L11_2
      end
      L11_2 = L2_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.pair_chests
      L12_2 = L8_2.id
      L11_2 = L11_2[L12_2]
      L12_2 = L2_1.instance
      L13_2 = L12_2
      L12_2 = L12_2.server_time
      L12_2 = L12_2(L13_2)
      L14_2 = L11_2
      L13_2 = L11_2.get_curr_month_taken
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = A0_2._widget_name_by_id
      L15_2 = L8_2.product_id
      L16_2 = {}
      L16_2.name = L9_2
      L16_2.curr_taken = L13_2
      L14_2[L15_2] = L16_2
      L15_2 = A0_2
      L14_2 = A0_2.update_month_key
      L16_2 = L8_2.product_id
      L14_2(L15_2, L16_2)
      L2_2 = L2_2 + 1
    end
  end
end

L7_1.fill_key_panel = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2._lock_update = true
end

L7_1.start_key = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._lock_update = false
  L4_2 = A0_2
  L3_2 = A0_2.get_widget_by_month_id
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.check_key
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L0_1.iif
  L6_2 = L4_2
  L7_2 = "#ffffff"
  L8_2 = "#4d4d4d"
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2.colour = L5_2
end

L7_1.update_month_key = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._widget_name_by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.curr_taken
  L3_2 = A0_2.chest_level
  L3_2 = L2_2 >= L3_2
  return L3_2
end

L7_1.check_key = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.ds
  L1_2 = L1_2.pair_chests
  L2_2 = L1_2
  L1_2 = L1_2.chest_ids
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L4_1.pair_chests
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.product_id
    if L9_2 ~= 0 then
      if L2_2 == nil then
        L10_2 = A0_2
        L9_2 = A0_2.check_key
        L11_2 = L8_2.product_id
        L9_2 = L9_2(L10_2, L11_2)
        L2_2 = L9_2
      elseif L2_2 then
        L10_2 = A0_2
        L9_2 = A0_2.check_key
        L11_2 = L8_2.product_id
        L9_2 = L9_2(L10_2, L11_2)
        L2_2 = L9_2
      end
    end
  end
  return L2_2
end

L7_1.check_chest_unlock = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._widget_name_by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.name
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L7_1.get_widget_by_month_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_chest_unlock
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.show_card_popup
    L4_2 = A0_2.root
    L5_2 = TRSTR
    L5_2 = L5_2["month_bonus_chest.need_keys"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A0_2.available
  if not L2_2 then
    L2_2 = A0_2.disabled_reason
    if L2_2 == "count" then
      L3_2 = A1_2
      L2_2 = A1_2.show_card_popup
      L4_2 = A0_2.root
      L5_2 = TRSTR
      L5_2 = L5_2["vip_shop.month_purchased"]
      L2_2(L3_2, L4_2, L5_2)
    end
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.get_free_chest
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L5_2 = A0_2.root
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_mouse_clicked = L8_1
return L7_1
