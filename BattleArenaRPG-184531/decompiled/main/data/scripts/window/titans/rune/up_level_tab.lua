local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.notification_popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rune_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.enchantment.modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.enchantment.item_fly_animation"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.rune.items_helper"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.titans.rune.level_delegate"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.icon"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.rune.level_progress"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.message_box"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.rune.up_level_tab"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L17_1
L18_1 = L18_1(L19_1)
L19_1 = L12_1.countable_item
L20_1 = L10_1.show_msg_popup
L18_1.show_msg_popup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._rune_data
  L2_2 = A0_2._rune_data
  if L2_2 then
    L2_2 = A0_2.data
    if L2_2 == L1_2 then
      goto lbl_82
    end
    A0_2.data = L1_2
    L2_2 = A0_2._rune_data
    L2_2 = L2_2.level
    L3_2 = L6_1.titans_runes_levelup
    L3_2 = L3_2.by_id
    L4_2 = L2_2 + 1
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = L3_2.price
    end
    A0_2.up_price = L4_2
    L4_2 = L6_1.titans_runes_levelup
    L4_2 = L4_2.by_id
    L5_2 = L2_2 + 1
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.price_titans_coins
    A0_2.up_price_titans_coins = L4_2
    L4_2 = A0_2.items_progress
    L5_2 = L4_2
    L4_2 = L4_2.setup_progress
    if L3_2 then
      L6_2 = L3_2.spark
      if L6_2 then
        goto lbl_33
      end
    end
    L6_2 = 0
    ::lbl_33::
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "active_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "load_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.visible = true
    L5_2.visible = false
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "rune_item"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.findSkinWidget
    L9_2 = "rune_cell"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = L9_1.fill_layout
    L9_2 = L7_2
    L10_2 = {}
    L11_2 = A0_2._rune_data
    L11_2 = L11_2.id
    L10_2.id = L11_2
    L10_2.level = nil
    L11_2 = {}
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L6_2
    L8_2 = L6_2.findSkinWidget
    L10_2 = "minus"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "rune_name"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.get_titans_rune_name
    L10_2 = A0_2.data
    L10_2 = L10_2.def
    L10_2 = L10_2.id
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
    L10_2 = A0_2
    L9_2 = A0_2.update_buy_button
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.update_progress
    L9_2(L10_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.clear_rune
    L2_2(L3_2)
  end
  ::lbl_82::
end

L18_1.update_state = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "active_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "rune_lv"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "rune_descr"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.data
  L7_2 = L7_2.def
  L7_2 = L7_2.rune_template_def
  L7_2 = L7_2.levels
  L7_2 = L7_2[A1_2]
  L8_2 = A0_2.data
  L8_2 = L8_2.def
  L8_2 = L8_2.rune_template_def
  L8_2 = L8_2.levels
  L9_2 = A1_2 + A2_2
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = ""
  L10_2 = ""
  L11_2 = 0
  L12_2 = pairs
  L13_2 = L7_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = string
    L17_2 = L17_2.match
    L18_2 = L15_2
    L19_2 = "(.*)_INC"
    L17_2 = L17_2(L18_2, L19_2)
    if 0 < L16_2 and L17_2 then
      L10_2 = L15_2
      L18_2 = "ATTR_"
      L19_2 = L17_2
      L9_2 = L18_2 .. L19_2
      L11_2 = L16_2
      break
    end
  end
  L12_2 = L8_2[L10_2]
  if not L12_2 then
    L12_2 = 0
  end
  L13_2 = A0_2._rune_data
  L13_2 = L13_2.max_level
  L14_2 = A0_2._rune_data
  L14_2 = L14_2.level
  if L13_2 <= L14_2 then
    L13_2 = TRSTR
    L13_2 = L13_2["hero_info.level"]
    L14_2 = " #24D540"
    L15_2 = TRSTR
    L15_2 = L15_2["hero_info.maximum"]
    L13_2 = L13_2 .. L14_2 .. L15_2
    L5_2.caption = L13_2
    L13_2 = TRSTR
    L13_2 = L13_2[L9_2]
    L14_2 = ":#24D540 +"
    L15_2 = L11_2
    L16_2 = "%"
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    L6_2.caption = L13_2
  else
    L13_2 = math
    L13_2 = L13_2.min
    L14_2 = A1_2 + A2_2
    L15_2 = A3_2
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = TRSTR
    L14_2 = L14_2["hero_info.level"]
    L15_2 = " "
    L16_2 = A1_2
    L17_2 = "#24D540 -> "
    L18_2 = L13_2
    L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
    L5_2.caption = L14_2
    L14_2 = TRSTR
    L14_2 = L14_2[L9_2]
    L15_2 = ": "
    L16_2 = L11_2
    L17_2 = "%"
    L18_2 = "#24D540 -> "
    L19_2 = L12_2
    L20_2 = "%"
    L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
    L6_2.caption = L14_2
  end
end

L18_1.update_leveleup_info = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A0_2._rune_data
  L3_2 = L3_2.level
  L4_2 = 0
  L5_2 = 1
  L6_2 = L6_1.titans_runes_levelup
  L6_2 = L6_2.by_id
  L7_2 = L3_2 + 1
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.spark
  L8_2 = L6_2.price
  L9_2 = L6_2.price_titans_coins
  L10_2 = L7_2
  L11_2 = 0
  L12_2 = nil
  L13_2 = ipairs
  L14_2 = A0_2.items
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.chosen_count
    if 0 < L18_2 then
      L18_2 = L17_2.def
      L18_2 = L18_2.enhance_value
      L19_2 = L17_2.chosen_count
      L18_2 = L18_2 * L19_2
      L4_2 = L4_2 + L18_2
      L18_2 = math
      L18_2 = L18_2.floor
      L19_2 = L4_2 / L7_2
      L18_2 = L18_2(L19_2)
      L11_2 = L18_2
      if 1 < L11_2 then
        L18_2 = 2
        L19_2 = L11_2
        L20_2 = 1
        for L21_2 = L18_2, L19_2, L20_2 do
          L22_2 = L6_1.titans_runes_levelup
          L22_2 = L22_2.by_id
          L23_2 = L3_2 + L21_2
          L22_2 = L22_2[L23_2]
          L23_2 = L22_2.spark
          L10_2 = L10_2 + L23_2
          if L4_2 >= L10_2 then
            L24_2 = L5_2 + L3_2
            if A2_2 > L24_2 then
              L5_2 = L5_2 + 1
              L24_2 = L22_2.price
              L8_2 = L8_2 + L24_2
              L24_2 = L22_2.price_titans_coins
              L9_2 = L9_2 + L24_2
          end
          elseif not L12_2 then
            L12_2 = L23_2
            break
          end
        end
      end
    end
  end
  if L7_2 <= L4_2 then
    A0_2.up_few_price = L8_2
    A0_2.up_few_price_titans_coins = L9_2
  end
  if 0 < L4_2 then
    if L4_2 > L10_2 and L11_2 == L5_2 then
      L13_2 = L4_2 - L10_2
      A0_2.extra_count_sparks = L13_2
    elseif L4_2 < L10_2 and L11_2 > L5_2 then
      L13_2 = L10_2 - L12_2
      L13_2 = L4_2 - L13_2
      A0_2.extra_count_sparks = L13_2
    end
  end
  L13_2 = L5_1.configure_two_price_purchase_button
  L14_2 = A1_2
  L15_2 = L8_2
  L16_2 = L7_1.currency
  L16_2 = L16_2.gold
  L17_2 = L9_2
  L18_2 = L7_1.currency
  L18_2 = L18_2.titans_coins
  L19_2 = TRSTR
  L19_2 = L19_2["rune.upgrade_by"]
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_leveleup_info
  L15_2 = L3_2
  L16_2 = L5_2
  L17_2 = A2_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
end

L18_1.update_buy_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "update_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "update_max_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = false
  L3_2 = A0_2.data
  if L3_2 then
    L3_2 = A0_2._rune_data
    if L3_2 then
      goto lbl_37
    end
  end
  L3_2 = L5_1.configure_two_price_purchase_button
  L4_2 = L1_2
  L5_2 = 0
  L6_2 = L7_1.currency
  L6_2 = L6_2.gold
  L7_2 = 0
  L8_2 = L7_1.currency
  L8_2 = L8_2.titans_coins
  L9_2 = TRSTR
  L9_2 = L9_2["rune.upgrade_by"]
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = L5_1.configure_purchase_button
  L4_2 = L2_2
  L5_2 = 0
  L6_2 = L7_1.currency
  L6_2 = L6_2.gems
  L7_2 = TRSTR
  L7_2 = L7_2["rune.max_upgrade_by"]
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L1_2.stateSelected = false
  do return end
  ::lbl_37::
  L3_2 = A0_2.data
  L3_2 = L3_2.def
  L4_2 = A0_2._rune_data
  L4_2 = L4_2.max_level
  L5_2 = A0_2._rune_data
  L5_2 = L5_2.level
  L6_2 = L4_2 <= L5_2
  if L6_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L2_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.MAXIMUM"]
    L1_2.caption = L7_2
    return
  end
  L7_2 = L8_1.rune_level_up_max
  L8_2 = L7_2.calc_price_titans
  L9_2 = L3_2.quality
  L10_2 = L5_2
  L11_2 = nil
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L5_1.configure_purchase_button
  L10_2 = L2_2
  L11_2 = L8_2
  L12_2 = L7_1.currency
  L12_2 = L12_2.gems
  L13_2 = TRSTR
  L13_2 = L13_2["rune.max_upgrade_by"]
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = not L6_2
  L2_2.stateSelected = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.update_buy_info
  L11_2 = L1_2
  L12_2 = L4_2
  L9_2(L10_2, L11_2, L12_2)
end

L18_1.update_buy_button = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L6_1
  L3_2 = L2_2
  L2_2 = L2_2.get_items_by_category
  L4_2 = L7_1.item_category_types
  L4_2 = L4_2.titans_rune_spark
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L19_1
    L9_2 = L7_2.id
    L10_2 = L7_2
    L12_2 = L1_2
    L11_2 = L1_2.get_items_count
    L13_2 = L7_2.id
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2
    L8_2.idx = L6_2
  end
  L3_2 = A0_2._tap_helper
  if L3_2 then
    L3_2 = A0_2._tap_helper
    L4_2 = L3_2
    L3_2 = L3_2.update_data
    L5_2 = A0_2.items
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._tap_helper
    L4_2 = L3_2
    L3_2 = L3_2.apply_old_data
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_progress
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_tap_helper
  L6_2 = L3_2
  L7_2 = A0_2.items
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2._tap_helper = L4_2
  L4_2 = A0_2._tap_helper
  L3_2.delegate = L4_2
end

L18_1.fill_items = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.titans_get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.quality
    L11_2 = L6_1.titans_runes_rank_up
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L11_2 = L11_2.max_level
    L9_2.max_level = L11_2
    L11_2 = L9_2.max_level
    L12_2 = L9_2.level
    if L11_2 > L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  L7_2 = L5_1.common_rune_comp
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  L7_2 = L5_1.common_rune_comp
  L5_2(L6_2, L7_2)
  A0_2.runes = L3_2
  A0_2.runes_max = L4_2
  L5_2 = A0_2._rune_data
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = A0_2.runes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L12_2.idx = L10_2
    if L5_2 then
      L13_2 = L5_2.id
      L14_2 = L12_2.id
      if L13_2 == L14_2 then
        L13_2 = L5_2.level
        L14_2 = L12_2.level
        if L13_2 == L14_2 then
          L12_2.is_chosen = true
          L6_2 = L10_2
        end
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2.runes_max
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L12_2.idx = L10_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.update_area
  L7_2(L8_2)
  L7_2 = A0_2._runes_tap_delegate
  if L7_2 then
    L7_2 = A0_2._runes_max_delegate
    if L7_2 then
      L7_2 = A0_2._runes_tap_delegate
      L8_2 = L7_2
      L7_2 = L7_2.update_data
      L9_2 = A0_2.runes
      L7_2(L8_2, L9_2)
      L7_2 = A0_2._runes_max_delegate
      L8_2 = L7_2
      L7_2 = L7_2.update_data
      L9_2 = A0_2.runes_max
      L7_2(L8_2, L9_2)
      return
    end
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "runes_list"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "list"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "runes_max_list"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findSkinWidget
  L12_2 = "list"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A0_2
  L11_2 = A0_2.create_runes_tap_delegate
  L13_2 = L8_2
  L14_2 = A0_2.runes
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2._runes_tap_delegate = L11_2
  L11_2 = A0_2._runes_tap_delegate
  L8_2.delegate = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.create_runes_tap_delegate
  L13_2 = L10_2
  L14_2 = A0_2.runes_max
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2._runes_max_delegate = L11_2
  L11_2 = A0_2._runes_max_delegate
  L10_2.delegate = L11_2
  if L6_2 then
    L12_2 = A0_2
    L11_2 = A0_2.update_current_item
    L13_2 = L6_2
    L11_2(L12_2, L13_2)
  end
end

L18_1.fill_runes = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L13_1
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2
  return L3_2(L4_2, L5_2, L6_2)
end

L18_1.create_runes_tap_delegate = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.is_titan = true
  L3_2 = L12_1
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2
  return L3_2(L4_2, L5_2, L6_2)
end

L18_1.create_tap_helper = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.data
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_msg_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["rune.update.choose_rune"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A0_2.data
  L2_2 = L2_2.level
  L3_2 = A0_2.data
  L3_2 = L3_2.max_level
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_level_limit_popup
    L4_2 = A1_2
    L5_2 = A0_2.data
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_msg_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["rune.add_craft_items_text"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = L4_1.instance
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.chosen_count
    if 0 < L10_2 then
      L10_2 = {}
      L11_2 = L9_2.id
      L10_2.id = L11_2
      L11_2 = L9_2.chosen_count
      L10_2.c = L11_2
      L11_2 = {}
      L12_2 = L9_2.id
      L11_2.id = L12_2
      L12_2 = L9_2.chosen_count
      L11_2.amount = L12_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L5_2 = A0_2.up_few_price
  if not L5_2 then
    L5_2 = A0_2.up_price
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_resource
  L8_2 = L7_1.currency
  L8_2 = L8_2.gold
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 > L6_2 then
    L7_2 = L3_1.need_more_gold
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
    return
  end
  L7_2 = A0_2.up_few_price_titans_coins
  if not L7_2 then
    L7_2 = A0_2.up_price_titans_coins
  end
  L8_2 = L2_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_resource
  L10_2 = L7_1.currency
  L10_2 = L10_2.titans_coins
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 > L8_2 then
    L9_2 = L3_1.need_more_titans_coins
    L10_2 = {}
    L10_2.cost = L7_2
    L9_2(L10_2)
    return
  end
  L9_2 = L8_1.rune_level_up
  L10_2 = {}
  L11_2 = A0_2._rune_data
  L11_2 = L11_2.id
  L10_2.id = L11_2
  L11_2 = A0_2._rune_data
  L11_2 = L11_2.level
  L10_2.level = L11_2
  L10_2.used = L3_2
  L9_2 = L9_2(L10_2)
  L11_2 = L2_2
  L10_2 = L2_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = A0_2._rune_data
    L10_2 = L10_2.id
    L11_2 = L9_2.new_rune_level
    L12_2 = A0_2.data
    L12_2 = L12_2.def
    L12_2 = L12_2.quality
    L13_2 = A0_2.window
    L14_2 = L13_2
    L13_2 = L13_2.update_rune_data
    L15_2 = A0_2._rune_data
    L15_2 = L15_2.id
    L16_2 = L9_2.new_rune_level
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = A0_2.window
    L14_2 = L13_2
    L13_2 = L13_2.set_changes
    L13_2(L14_2)
    L14_2 = A0_2
    L13_2 = A0_2.set_rune_data
    L13_2(L14_2)
    L13_2 = L14_1.animate_widget
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "rune_item"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = nil
    L16_2 = 1.2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = {}
    L14_2 = "titan_rune_level_up"
    L13_2[1] = L14_2
    L14_2 = application
    L14_2 = L14_2.stat
    L15_2 = L14_2
    L14_2 = L14_2.spent
    L16_2 = {}
    L17_2 = L7_1.currency
    L17_2 = L17_2._tostring
    L18_2 = L9_2.currency
    L17_2 = L17_2[L18_2]
    L16_2.currency = L17_2
    L17_2 = L9_2.spent_currency
    L16_2.amount = L17_2
    L16_2.mechanics = L13_2
    L17_2 = L4_1.instance
    L17_2 = L17_2.model
    L17_2 = L17_2.user
    L17_2 = L17_2.resources
    L18_2 = L7_1.currency
    L18_2 = L18_2._tostring
    L19_2 = L9_2.currency
    L18_2 = L18_2[L19_2]
    L17_2 = L17_2[L18_2]
    L16_2.value = L17_2
    L14_2(L15_2, L16_2)
    L14_2 = application
    L14_2 = L14_2.stat
    L15_2 = L14_2
    L14_2 = L14_2.spent
    L16_2 = {}
    L17_2 = L7_1.currency
    L17_2 = L17_2._tostring
    L18_2 = L9_2.titans_coins_currency
    L17_2 = L17_2[L18_2]
    L16_2.currency = L17_2
    L17_2 = L9_2.spent_titans_coins_currency
    L16_2.amount = L17_2
    L16_2.mechanics = L13_2
    L17_2 = L4_1.instance
    L17_2 = L17_2.model
    L17_2 = L17_2.user
    L17_2 = L17_2.resources
    L18_2 = L7_1.currency
    L18_2 = L18_2._tostring
    L19_2 = L9_2.titans_coins_currency
    L18_2 = L18_2[L19_2]
    L17_2 = L17_2[L18_2]
    L16_2.value = L17_2
    L14_2(L15_2, L16_2)
    L14_2 = L5_1.spent_items_stat
    L15_2 = L4_2
    L16_2 = {}
    L17_2 = "rune"
    L16_2[1] = L17_2
    L14_2(L15_2, L16_2)
    L14_2 = application
    L14_2 = L14_2.stat
    L15_2 = L14_2
    L14_2 = L14_2.send_event
    L16_2 = "titan_rune_upgrade"
    L17_2 = L0_1.merge
    L18_2 = L13_2
    L19_2 = {}
    L19_2.type = "items"
    L19_2.sub_type = "titans_rune"
    L19_2.item = L10_2
    L19_2.value = L12_2
    L19_2.count = L11_2
    L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
    L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = A0_2._rune_data
    L14_2 = L14_2.level
    L15_2 = A0_2._rune_data
    L15_2 = L15_2.max_level
    if L14_2 == L15_2 then
      L14_2 = A0_2._tap_helper
      if L14_2 then
        L14_2 = A0_2._tap_helper
        L15_2 = L14_2
        L14_2 = L14_2.reset
        L14_2(L15_2)
      end
    else
      L14_2 = A0_2.progress
      L15_2 = L14_2
      L14_2 = L14_2.full_anim
      L14_2(L15_2)
    end
    L15_2 = A0_2
    L14_2 = A0_2.fill_items
    L14_2(L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.fill_runes
    L14_2(L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.update_state
    L14_2(L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.update_current_item
    L14_2(L15_2)
    A0_2.extra_count_sparks = nil
  end
  A0_2.up_few_price = nil
  A0_2.up_few_price_titans_coins = nil
end

L18_1.on_update_btn_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.data
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_msg_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["rune.update.choose_rune"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A0_2.data
  L2_2 = L2_2.level
  L3_2 = A0_2.data
  L3_2 = L3_2.max_level
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_level_limit_popup
    L4_2 = A1_2
    L5_2 = A0_2.data
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    return
  end
  L2_2 = L4_1.instance
  L3_2 = A0_2._rune_data
  L3_2 = L3_2.level
  L4_2 = L8_1.rune_level_up_max
  L5_2 = L4_2.calc_price_titans
  L6_2 = A0_2.data
  L6_2 = L6_2.def
  L6_2 = L6_2.quality
  L7_2 = L3_2
  L8_2 = nil
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = L3_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
    return
  end
  L7_2 = L8_1.rune_level_up_max
  L8_2 = {}
  L9_2 = A0_2._rune_data
  L9_2 = L9_2.id
  L8_2.id = L9_2
  L9_2 = A0_2._rune_data
  L9_2 = L9_2.level
  L8_2.level = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L2_2
  L8_2 = L2_2.execute
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = A0_2._rune_data
    L8_2 = L8_2.id
    L9_2 = L7_2.new_rune_level
    L10_2 = A0_2.data
    L10_2 = L10_2.def
    L10_2 = L10_2.quality
    L11_2 = A0_2.window
    L12_2 = L11_2
    L11_2 = L11_2.update_rune_data
    L13_2 = A0_2._rune_data
    L13_2 = L13_2.id
    L14_2 = L7_2.new_rune_level
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = A0_2.window
    L12_2 = L11_2
    L11_2 = L11_2.set_changes
    L11_2(L12_2)
    L12_2 = A0_2
    L11_2 = A0_2.set_rune_data
    L11_2(L12_2)
    L11_2 = L14_1.animate_widget
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "rune_item"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = nil
    L14_2 = 1.2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = {}
    L12_2 = "titan_rune_level_up"
    L11_2[1] = L12_2
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.spent
    L14_2 = {}
    L15_2 = L7_1.currency
    L15_2 = L15_2._tostring
    L16_2 = L7_2.currency
    L15_2 = L15_2[L16_2]
    L14_2.currency = L15_2
    L15_2 = L7_2.spent_currency
    L14_2.amount = L15_2
    L14_2.mechanics = L11_2
    L15_2 = L4_1.instance
    L15_2 = L15_2.model
    L15_2 = L15_2.user
    L15_2 = L15_2.resources
    L16_2 = L7_1.currency
    L16_2 = L16_2._tostring
    L17_2 = L7_2.currency
    L16_2 = L16_2[L17_2]
    L15_2 = L15_2[L16_2]
    L14_2.value = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.send_event
    L14_2 = "titan_rune_upgrade"
    L15_2 = L0_1.merge
    L16_2 = L11_2
    L17_2 = {}
    L17_2.type = "items"
    L17_2.sub_type = "titans_rune"
    L17_2.item = L8_2
    L17_2.value = L10_2
    L17_2.count = L9_2
    L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L12_2 = A0_2._tap_helper
    if L12_2 then
      L12_2 = A0_2._tap_helper
      L13_2 = L12_2
      L12_2 = L12_2.reset
      L12_2(L13_2)
    end
    L13_2 = A0_2
    L12_2 = A0_2.fill_items
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.fill_runes
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_state
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_current_item
    L12_2(L13_2)
  end
end

L18_1.on_update_max_btn_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L6_1.titans_runes_rank_up
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = "rune.update_lv.is_max"
  L5_2 = A2_2.def
  L5_2 = L5_2.quality
  if L3_2 <= L5_2 then
    L4_2 = "rune.update_lv.is_max_limit"
  end
  L5_2 = L5_1.quality_to_color
  L6_2 = A2_2.def
  L6_2 = L6_2.quality
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.quality_to_name
  L7_2 = A2_2.def
  L7_2 = L7_2.quality
  L6_2 = L6_2(L7_2)
  L7_2 = "#ffffff"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2[L4_2]
  L7_2.quality = L5_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.error_msg_popup
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L18_1.show_level_limit_popup = L20_1
return L18_1
