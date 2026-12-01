local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.bubble"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.shop.shop_autosell_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.shop.shop_cell_stone"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.shop.shop_cell_item"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.shop.shop_cell_chest"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.shop.shop_cell_relic"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.shop.shop_cell_collection"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.shop.shop_cell_cyber"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.shop.shop_cell_festive"
L16_1 = L16_1(L17_1)

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.class
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.max_visible_items = 6
  L1_2.item_left_right_border = 4
  L1_2.items_per_line = 3
  L1_2.item_width = 144
  L1_2.item_heigh = 98
  L1_2.item_v_space = 7
  L2_2 = L1_2.item_v_space
  L1_2.item_x_space = L2_2
  L1_2.items_v_margin = 2
  
  function L2_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = log
    L2_3 = L2_3.debug
    L3_3 = "[shop_base_mixi]"
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = L1_2.baseclass
    L2_3 = L2_3._init
    L3_3 = A0_3
    L4_3 = ...
    L2_3(L3_3, L4_3)
    L2_3 = assert
    L3_3 = A1_3 == "market" or A1_3 == "trade_ship" or A1_3 == "pirate_ship" or A1_3 == "spaceport" or A1_3 == "arena" or A1_3 == "expedition" or A1_3 == "guild_expedition" or A1_3 == "relic" or A1_3 == "tournament" or A1_3 == "dungeon" or A1_3 == "collection" or A1_3 == "islands" or A1_3 == "assignments" or A1_3 == "cyber" or A1_3 == "titans" or A1_3 == "festive" or A1_3 == "hero_event" or A1_3 == "depths_chaos"
    L2_3(L3_3)
    A0_3.category = A1_3
    L2_3 = A0_3.category
    if L2_3 == "market" then
      A0_3.show_sound = "tap_market"
    end
    A0_3.time = 1
    L2_3 = {}
    A0_3._resource_items = L2_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L4_3 = A2_3
    L3_3 = A2_3.get_type
    L3_3 = L3_3(L4_3)
    L4_3 = L1_1.shop_slot_type
    L4_3 = L4_3.item
    if L3_3 == L4_3 then
      L4_3 = A2_3
      L3_3 = A2_3.get_def
      L3_3 = L3_3(L4_3)
      L3_3 = L3_3.category
      L4_3 = L1_1.item_category_types
      L4_3 = L4_3.soul_stone
      if L3_3 == L4_3 then
        L3_3 = L10_1
        L4_3 = A1_3
        L5_3 = A2_3
        L6_3 = A0_3.category
        return L3_3(L4_3, L5_3, L6_3)
      end
      L3_3 = L11_1
      L4_3 = A1_3
      L5_3 = A2_3
      L6_3 = A0_3.category
      return L3_3(L4_3, L5_3, L6_3)
    else
      L4_3 = A2_3
      L3_3 = A2_3.get_type
      L3_3 = L3_3(L4_3)
      L4_3 = L1_1.shop_slot_type
      L4_3 = L4_3.chest
      if L3_3 == L4_3 then
        L3_3 = L12_1
        L4_3 = A1_3
        L5_3 = A2_3
        L6_3 = A0_3.category
        return L3_3(L4_3, L5_3, L6_3)
      else
        L4_3 = A2_3
        L3_3 = A2_3.get_type
        L3_3 = L3_3(L4_3)
        L4_3 = L1_1.shop_slot_type
        L4_3 = L4_3.relic
        if L3_3 == L4_3 then
          L3_3 = L13_1
          L4_3 = A1_3
          L5_3 = A2_3
          L6_3 = A0_3.category
          return L3_3(L4_3, L5_3, L6_3)
        else
          L4_3 = A2_3
          L3_3 = A2_3.get_type
          L3_3 = L3_3(L4_3)
          L4_3 = L1_1.shop_slot_type
          L4_3 = L4_3.collection_item
          if L3_3 == L4_3 then
            L3_3 = L14_1
            L4_3 = A1_3
            L5_3 = A2_3
            L6_3 = A0_3.category
            return L3_3(L4_3, L5_3, L6_3)
          else
            L4_3 = A2_3
            L3_3 = A2_3.get_type
            L3_3 = L3_3(L4_3)
            L4_3 = L1_1.shop_slot_type
            L4_3 = L4_3.cyber_item
            if L3_3 == L4_3 then
              L3_3 = L15_1
              L4_3 = A1_3
              L5_3 = A2_3
              L6_3 = A0_3.category
              return L3_3(L4_3, L5_3, L6_3)
            else
              L4_3 = A2_3
              L3_3 = A2_3.get_type
              L3_3 = L3_3(L4_3)
              L4_3 = L1_1.shop_slot_type
              L4_3 = L4_3.festive_item
              if L3_3 == L4_3 then
                L3_3 = L16_1
                L4_3 = A1_3
                L5_3 = A2_3
                L6_3 = A0_3.category
                L7_3 = A0_3
                return L3_3(L4_3, L5_3, L6_3, L7_3)
              else
                L3_3 = assert
                L4_3 = "unknown item type"
                L3_3(L4_3)
              end
            end
          end
        end
      end
    end
  end
  
  L1_2.create_item = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L2_3 = A0_3
    L1_3 = A0_3.get_model
    L1_3 = L1_3(L2_3)
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3 = L2_3(L3_3)
    L4_3 = L1_3
    L3_3 = L1_3.get_items
    L5_3 = L2_3
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    L5_3 = {}
    A0_3.items = L5_3
    L5_3 = ipairs
    L6_3 = L4_3
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L11_3 = A0_3
      L10_3 = A0_3.create_item
      L12_3 = L8_3
      L13_3 = L9_3
      L10_3 = L10_3(L11_3, L12_3, L13_3)
      if L10_3 then
        L11_3 = table
        L11_3 = L11_3.insert
        L12_3 = A0_3.items
        L13_3 = L10_3
        L11_3(L12_3, L13_3)
      end
    end
    L6_3 = A0_3
    L5_3 = A0_3.sort_items
    L5_3(L6_3)
    L5_3 = not L3_3
    return L5_3
  end
  
  L1_2.fill_data = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.get_group
    L2_3 = L2_3(L3_3)
    L4_3 = A1_3
    L3_3 = A1_3.get_group
    L3_3 = L3_3(L4_3)
    if L2_3 == L3_3 then
      L5_3 = A0_3
      L4_3 = A0_3.get_group_priority
      L4_3 = L4_3(L5_3)
      L6_3 = A1_3
      L5_3 = A1_3.get_group_priority
      L5_3 = L5_3(L6_3)
      L4_3 = L4_3 < L5_3
      return L4_3
    end
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L1_2.item_comaprator = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = table
    L1_3 = L1_3.sort
    L2_3 = A0_3.items
    L3_3 = L1_2.item_comaprator
    L1_3(L2_3, L3_3)
  end
  
  L1_2.sort_items = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = L1_2.baseclass
    L1_3 = L1_3.on_show
    L2_3 = A0_3
    L1_3(L2_3)
    L2_3 = A0_3
    L1_3 = A0_3.update_window
    L1_3(L2_3)
    L2_3 = A0_3
    L1_3 = A0_3.update_new
    L1_3(L2_3)
  end
  
  L1_2.on_show = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3
    L2_3 = A0_3
    L1_3 = A0_3.fill_data
    L1_3 = L1_3(L2_3)
    L3_3 = A0_3
    L2_3 = A0_3.add_item_cells
    L2_3(L3_3)
    L3_3 = A0_3
    L2_3 = A0_3.setup_window
    L2_3(L3_3)
    if L1_3 then
      L3_3 = A0_3
      L2_3 = A0_3.animate_refresh_items
      L2_3(L3_3)
    end
  end
  
  L1_2.update_window = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A0_3._resource_items
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.setup_notification
      if L6_3 then
        L7_3 = L5_3
        L6_3 = L5_3.setup_notification
        L6_3(L7_3)
      end
    end
  end
  
  L1_2.update_new = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L7_1
    L3_3 = A0_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    if not L3_3 then
      L3_3 = error
      L4_3 = "not found resource widget "
      L5_3 = A1_3
      L4_3 = L4_3 .. L5_3
      L3_3 = L3_3(L4_3)
    end
    L4_3 = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = A0_3._resource_items
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
    L3_3 = "configure_"
    L4_3 = L2_3._resource_name
    L5_3 = "_label"
    L3_3 = L3_3 .. L4_3 .. L5_3
    L3_3 = L6_1[L3_3]
    if L3_3 then
      L4_3 = L3_3
      L5_3 = L2_3
      L4_3(L5_3)
    end
    return L2_3
  end
  
  L1_2.register_resource_ui = L2_2
  
  function L2_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = L1_2.baseclass
    L1_3 = L1_3.on_show_modal
    L2_3 = A0_3
    L3_3 = ...
    L1_3(L2_3, L3_3)
    L2_3 = A0_3
    L1_3 = A0_3.update_counters
    L1_3(L2_3)
    L2_3 = A0_3
    L1_3 = A0_3.update_new
    L1_3(L2_3)
  end
  
  L1_2.on_show_modal = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A0_3._resource_items
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L5_3
      L6_3 = L5_3.discard
      L6_3(L7_3)
    end
    L1_3 = {}
    A0_3._resource_items = L1_3
  end
  
  L1_2.discard_resource_items = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.discard_resource_items
    L1_3(L2_3)
    L1_3 = L1_2.baseclass
    L1_3 = L1_3.on_close
    L2_3 = A0_3
    L1_3(L2_3)
  end
  
  L1_2.on_close = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = true
    L2_3 = L3_1.instance
    L2_3 = L2_3.model
    if L1_3 then
      L4_3 = A0_3
      L3_3 = A0_3.update_items
      L3_3(L4_3)
    end
  end
  
  L1_2.update_counters = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2.baseclass
    L2_3 = L2_3.update
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.privileges_time
    if L2_3 then
      L2_3 = A0_3.time
      L2_3 = L2_3 - A1_3
      A0_3.time = L2_3
      L2_3 = A0_3.time
      if L2_3 <= 0 then
        L2_3 = A0_3.time
        L2_3 = L2_3 + 1
        A0_3.time = L2_3
        L2_3 = L3_1.instance
        L3_3 = L2_3
        L2_3 = L2_3.server_time
        L2_3 = L2_3(L3_3)
        L3_3 = A0_3.privileges_time
        if L2_3 > L3_3 then
          A0_3.privileges_time = nil
          L4_3 = A0_3
          L3_3 = A0_3.setup_refresh
          L3_3(L4_3)
        end
      end
    end
  end
  
  L1_2.update = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L1_3 = L3_1.instance
    L3_3 = A0_3
    L2_3 = A0_3.get_model
    L2_3 = L2_3(L3_3)
    L3_3 = L2_1.markets
    L3_3 = L3_3.by_name
    L4_3 = A0_3.category
    L3_3 = L3_3[L4_3]
    L5_3 = L1_3
    L4_3 = L1_3.server_time
    L4_3 = L4_3(L5_3)
    L6_3 = L2_3
    L5_3 = L2_3.get_next_refresh_time
    L5_3 = L5_3(L6_3)
    L6_3 = L5_1.timestamp_to_time
    L7_3 = application
    L7_3 = L7_3.app
    L7_3 = L7_3.UTCOffset
    L7_3 = L5_3 + L7_3
    L6_3 = L6_3(L7_3)
    L7_3 = L5_1.timestamp_to_time
    L8_3 = application
    L8_3 = L8_3.app
    L8_3 = L8_3.UTCOffset
    L8_3 = L4_3 + L8_3
    L7_3 = L7_3(L8_3)
    L8_3 = L6_3.minutes
    if L8_3 < 10 then
      L9_3 = "0"
      L10_3 = L8_3
      L8_3 = L9_3 .. L10_3
    end
    L9_3 = TRSTR
    L9_3 = L9_3["shop.today"]
    L10_3 = L7_3.day_of_week
    L11_3 = L6_3.day_of_week
    if L10_3 ~= L11_3 then
      L10_3 = TRSTR
      L9_3 = L10_3["shop.tomorrow"]
    end
    L10_3 = A0_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "refresh_label"
    L10_3 = L10_3(L11_3, L12_3)
    L11_3 = L0_1.format
    L12_3 = {}
    L13_3 = TRSTR
    L13_3 = L13_3["shop.refresh_at_format"]
    L12_3.day = L9_3
    L14_3 = L6_3.hours
    L12_3.hh = L14_3
    L12_3.mm = L8_3
    L12_3[1] = L13_3
    L11_3 = L11_3(L12_3)
    L10_3.caption = L11_3
    L11_3 = A0_3
    L10_3 = A0_3.setup_refresh
    L10_3(L11_3)
  end
  
  L1_2.setup_window = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L1_3 = L3_1.instance
    L3_3 = L1_3
    L2_3 = L1_3.server_time
    L2_3 = L2_3(L3_3)
    L4_3 = A0_3
    L3_3 = A0_3.get_model
    L3_3 = L3_3(L4_3)
    L4_3 = A0_3.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "refresh"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L1_3.model
    L5_3 = L5_3.champion_privileges
    L6_3 = L5_3
    L5_3 = L5_3.bonus_is_available
    L7_3 = L2_3
    L8_3 = A0_3.category
    L9_3 = "_refresh"
    L8_3 = L8_3 .. L9_3
    L5_3 = L5_3(L6_3, L7_3, L8_3)
    if L5_3 then
      L6_3 = TRSTR
      L6_3 = L6_3["dungeon.reset_bnt.caption"]
      L4_3.caption = L6_3
      L4_3.stateSelected = true
      L4_3.enabled = true
      L6_3 = L1_3.model
      L6_3 = L6_3.champion_privileges
      L7_3 = L6_3
      L6_3 = L6_3.get_end_at
      L6_3 = L6_3(L7_3)
      A0_3.privileges_time = L6_3
      return
    end
    L7_3 = L3_3
    L6_3 = L3_3.get_paid_reset_price
    L8_3 = L2_3
    L6_3, L7_3 = L6_3(L7_3, L8_3)
    L9_3 = L3_3
    L8_3 = L3_3.paid_reset_available
    L10_3 = L2_3
    L8_3, L9_3 = L8_3(L9_3, L10_3)
    L10_3 = L0_1.format
    L11_3 = {}
    L12_3 = TRSTR
    L12_3 = L12_3["shop.refresh_for"]
    L11_3.price = L6_3
    L13_3 = TRSTR
    L14_3 = "icon_"
    L15_3 = L1_1.currency
    L15_3 = L15_3._tostring
    L15_3 = L15_3[L7_3]
    L14_3 = L14_3 .. L15_3
    L13_3 = L13_3[L14_3]
    L11_3.currency = L13_3
    L11_3[1] = L12_3
    L10_3 = L10_3(L11_3)
    L4_3.caption = L10_3
    L4_3.stateSelected = L8_3
    L4_3.enabled = true
  end
  
  L1_2.setup_refresh = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L3_1.instance
    L1_3 = L1_3.model
    L2_3 = "shop_"
    L3_3 = A0_3.category
    L2_3 = L2_3 .. L3_3
    L1_3 = L1_3[L2_3]
    return L1_3
  end
  
  L1_2.get_model = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = A0_3.items_v_margin
    L2_3 = 0
    L3_3 = 0
    L4_3 = ipairs
    L5_3 = A0_3.items
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = A0_3.items_per_line
      if L3_3 >= L9_3 then
        L3_3 = 0
        L2_3 = 0
        L9_3 = A0_3.item_heigh
        L9_3 = L1_3 + L9_3
        L10_3 = A0_3.item_v_space
        L1_3 = L9_3 + L10_3
      end
      L9_3 = L8_3.layout
      if L9_3 then
        L9_3 = L8_3.layout
        L10_3 = {}
        L11_3 = L2_3
        L12_3 = L1_3
        L10_3[1] = L11_3
        L10_3[2] = L12_3
        L9_3.position = L10_3
        L9_3 = L8_3.layout
        L10_3 = {}
        L11_3 = A0_3.item_width
        L12_3 = A0_3.item_heigh
        L10_3[1] = L11_3
        L10_3[2] = L12_3
        L9_3.size = L10_3
        L9_3 = L8_3.layout
        L10_3 = {}
        L11_3 = A0_3.item_width
        L11_3 = L11_3 * 0.5
        L12_3 = A0_3.item_heigh
        L12_3 = L12_3 * 0.5
        L10_3[1] = L11_3
        L10_3[2] = L12_3
        L9_3.Origin = L10_3
      end
      L9_3 = A0_3.item_width
      L9_3 = L2_3 + L9_3
      L10_3 = A0_3.item_x_space
      L2_3 = L9_3 + L10_3
      L3_3 = L3_3 + 1
    end
    L4_3 = A0_3.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "items_list"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = {}
    L6_3 = L4_3.canvasSize
    L6_3 = L6_3.width
    L7_3 = A0_3.item_heigh
    L7_3 = L1_3 + L7_3
    L8_3 = A0_3.items_v_margin
    L7_3 = L7_3 + L8_3
    L5_3[1] = L6_3
    L5_3[2] = L7_3
    L4_3.canvasSize = L5_3
  end
  
  L1_2.realign_items = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "items_list"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = 0
    L3_3 = 0
    L4_3 = 0
    L5_3 = ipairs
    L6_3 = A0_3.items
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L10_3 = L9_3.layout
      if not L10_3 then
        L11_3 = L9_3
        L10_3 = L9_3.load_layout
        L12_3 = L1_3
        L13_3 = A0_3
        L10_3(L11_3, L12_3, L13_3)
      end
      L10_3 = L9_3.layout
      L11_3 = L10_3
      L10_3 = L10_3.findSkinWidget
      L12_3 = "button"
      L10_3 = L10_3(L11_3, L12_3)
      L11_3 = L10_3
      L10_3 = L10_3.eventMouseButtonClick
      
      function L12_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4
        L1_4 = A0_3
        L2_4 = L1_4
        L1_4 = L1_4.on_item_click
        L3_4 = L9_3
        L4_4 = A0_4
        L1_4(L2_4, L3_4, L4_4)
      end
      
      L10_3(L11_3, L12_3)
    end
    L6_3 = A0_3
    L5_3 = A0_3.realign_items
    L5_3(L6_3)
  end
  
  L1_2.fill_items_list = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L4_1.refresh_shop
    L3_3 = {}
    L4_3 = A0_3.category
    L3_3.shop = L4_3
    L3_3.paid = A1_3
    return L2_3(L3_3)
  end
  
  L1_2.create_refresh_command = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A1_3.use_privileges
    if L2_3 then
    else
      L2_3 = application
      L2_3 = L2_3.stat
      L3_3 = L2_3
      L2_3 = L2_3.send_event
      L4_3 = "spent"
      L5_3 = {}
      L6_3 = A0_3.category
      L5_3.mechanics = L6_3
      L5_3.k1 = "refresh_shop"
      L6_3 = A1_3.currency
      L5_3.type = L6_3
      L6_3 = A1_3.spent_currency
      L5_3.count = L6_3
      L6_3 = L3_1.instance
      L6_3 = L6_3.model
      L6_3 = L6_3.user
      L6_3 = L6_3.resources
      L7_3 = A1_3.currency
      L6_3 = L6_3[L7_3]
      L5_3.value = L6_3
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L1_2.send_refresh_stat = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L2_3 = {}
    L3_3 = ipairs
    L4_3 = A0_3.items
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L8_3 = table
      L8_3 = L8_3.insert
      L9_3 = L2_3
      L10_3 = L7_3.layout
      L8_3(L9_3, L10_3)
    end
    L3_3 = A0_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "refresh_label"
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L4_3 = A0_3.root
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "refresh_label"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = TRSTR
      L5_3 = L5_3["shop.refreshing"]
      L4_3.caption = L5_3
    end
    L5_3 = A0_3
    L4_3 = A0_3.create_refresh_command
    L6_3 = A1_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L3_1.instance
    L6_3 = L5_3
    L5_3 = L5_3.execute
    L7_3 = L4_3
    L5_3 = L5_3(L6_3, L7_3)
    if not L5_3 then
      return
    elseif A1_3 then
      L6_3 = A0_3
      L5_3 = A0_3.send_refresh_stat
      L7_3 = L4_3
      L5_3(L6_3, L7_3)
    end
    L6_3 = A0_3
    L5_3 = A0_3.fill_data
    L5_3(L6_3)
    L6_3 = A0_3
    L5_3 = A0_3.add_item_cells
    L7_3 = true
    L5_3(L6_3, L7_3)
    L5_3 = {}
    L6_3 = ipairs
    L7_3 = A0_3.items
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = L10_3.layout
      L11_3.visible = false
      L11_3 = table
      L11_3 = L11_3.insert
      L12_3 = L5_3
      L13_3 = L10_3.layout
      L11_3(L12_3, L13_3)
    end
    L6_3 = A0_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "items_list"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = {}
    L7_3.phases = 3
    L7_3.hard = 5
    L7_3.time = 0.5
    L8_3 = Sandbox
    L8_3 = L8_3.LuaThread
    
    function L9_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4
      L6_3.needMouse = false
      L0_4 = math
      L0_4 = L0_4.floor
      L1_4 = L5_3
      L1_4 = #L1_4
      L2_4 = A0_3.items_per_line
      L1_4 = L1_4 / L2_4
      L0_4 = L0_4(L1_4)
      L1_4 = 1
      L2_4 = A0_3.items_per_line
      L3_4 = 1
      for L4_4 = L1_4, L2_4, L3_4 do
        L5_4 = L0_4
        L6_4 = L5_3
        L6_4 = #L6_4
        L7_4 = A0_3.items_per_line
        L7_4 = L7_4 * L0_4
        L6_4 = L6_4 - L7_4
        L6_4 = L6_4 - L4_4
        if 0 <= L6_4 then
          L5_4 = L5_4 + 1
        end
        L6_4 = false
        L7_4 = 0
        L8_4 = L5_4 - 1
        L9_4 = 1
        for L10_4 = L7_4, L8_4, L9_4 do
          L11_4 = A0_3.items_per_line
          L11_4 = L10_4 * L11_4
          L11_4 = L11_4 + L4_4
          L11_4 = L2_3[L11_4]
          if L11_4 then
            L12_4 = L8_1
            L13_4 = L11_4
            L14_4 = L7_3
            L12_4 = L12_4(L13_4, L14_4)
            L13_4 = L12_4
            L12_4 = L12_4.hide
            L12_4(L13_4)
            L6_4 = true
          end
        end
        if L6_4 then
          L7_4 = coroutine
          L7_4 = L7_4.yield
          L8_4 = 0.2
          L7_4(L8_4)
        end
        L7_4 = 0
        L8_4 = L5_4 - 1
        L9_4 = 1
        for L10_4 = L7_4, L8_4, L9_4 do
          L11_4 = A0_3.items_per_line
          L11_4 = L10_4 * L11_4
          L11_4 = L11_4 + L4_4
          L11_4 = L5_3[L11_4]
          L12_4 = L8_1
          L13_4 = L11_4
          L14_4 = L7_3
          L12_4 = L12_4(L13_4, L14_4)
          L13_4 = L12_4
          L12_4 = L12_4.show
          L12_4(L13_4)
        end
        L7_4 = coroutine
        L7_4 = L7_4.yield
        L8_4 = 0.3
        L7_4(L8_4)
      end
      L1_4 = ipairs
      L2_4 = L2_3
      L1_4, L2_4, L3_4 = L1_4(L2_4)
      for L4_4, L5_4 in L1_4, L2_4, L3_4 do
        L6_4 = MyGUI
        L6_4 = L6_4.Gui
        L6_4 = L6_4.getInstancePtr
        L6_4 = L6_4()
        L7_4 = L6_4
        L6_4 = L6_4.destroyWidget
        L8_4 = L5_4
        L6_4(L7_4, L8_4)
      end
      L6_3.needMouse = true
      A0_3._animate_refresh = nil
      L1_4 = A0_3
      L2_4 = L1_4
      L1_4 = L1_4.setup_window
      L1_4(L2_4)
    end
    
    L8_3 = L8_3(L9_3)
    A0_3._animate_refresh = L8_3
    L8_3 = A0_3.thread
    L9_3 = L8_3
    L8_3 = L8_3.AddThread
    L10_3 = A0_3._animate_refresh
    L8_3(L9_3, L10_3)
  end
  
  L1_2.animate_refresh_items = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L2_3 = A0_3
    L1_3 = A0_3.get_model
    L1_3 = L1_3(L2_3)
    L2_3 = ipairs
    L3_3 = A0_3.items
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L1_3
      L7_3 = L1_3.get_cell_item
      L9_3 = L6_3.slot_idx
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = L6_3.def
      if L8_3 then
        L8_3 = L6_3.def
        L8_3 = L8_3.id
      end
      if L7_3 then
        if not L8_3 then
          goto lbl_30
        end
        L10_3 = L7_3
        L9_3 = L7_3.get_id
        L9_3 = L9_3(L10_3)
        if L8_3 == L9_3 then
          goto lbl_30
        end
      end
      L9_3 = log
      L9_3 = L9_3.info
      L10_3 = "[shop] shop_model is old or different by another reason"
      L9_3(L10_3)
      L10_3 = A0_3
      L9_3 = A0_3.close
      L9_3(L10_3)
      do return end
      ::lbl_30::
      L10_3 = L6_3
      L9_3 = L6_3.update_data
      L11_3 = L1_3
      L9_3(L10_3, L11_3)
      L9_3 = L6_3.layout
      if L9_3 then
        L10_3 = L6_3
        L9_3 = L6_3.fill_layout
        L11_3 = A0_3
        L9_3(L10_3, L11_3)
      end
    end
    L3_3 = A0_3
    L2_3 = A0_3.sort_items
    L2_3(L3_3)
    L3_3 = A0_3
    L2_3 = A0_3.realign_items
    L2_3(L3_3)
  end
  
  L1_2.update_items = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "items_list"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L2_3.canvasSize
    L3_3 = L3_3.width
    L4_3 = A0_3.item_x_space
    L4_3 = L4_3 * 2
    L3_3 = L3_3 - L4_3
    L4_3 = A0_3.items_per_line
    L3_3 = L3_3 / L4_3
    A0_3.item_width = L3_3
    L3_3 = A0_3.items
    L3_3 = #L3_3
    L4_3 = A0_3.max_visible_items
    if L3_3 > L4_3 then
      A0_3.items_v_margin = 1
    else
      A0_3.items_v_margin = 3
    end
    if not A1_3 then
      L3_3 = A0_3._animate_refresh
      if L3_3 then
        L3_3 = A0_3.thread
        L4_3 = L3_3
        L3_3 = L3_3.RemoveThread
        L5_3 = A0_3._animate_refresh
        L3_3(L4_3, L5_3)
        L2_3.needMouse = true
        A0_3._animate_refresh = nil
      end
      L4_3 = L2_3
      L3_3 = L2_3.destroyAllChilds
      L3_3(L4_3)
    end
    L4_3 = A0_3
    L3_3 = A0_3.fill_items_list
    L3_3(L4_3)
  end
  
  L1_2.add_item_cells = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "items_list"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.scrollToWidget
    L6_3 = A2_3
    L4_3(L5_3, L6_3)
    L5_3 = A0_3
    L4_3 = A0_3.start_thread
    
    function L6_3()
      local L0_4, L1_4, L2_4
      L0_4 = A1_3
      L1_4 = L0_4
      L0_4 = L0_4.on_click
      L2_4 = A0_3
      L0_4(L1_4, L2_4)
    end
    
    L4_3(L5_3, L6_3)
  end
  
  L1_2.on_item_click = L2_2
  
  function L2_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = L3_1.instance
    L1_3 = L1_3.model
    L1_3 = L1_3.inventory
    L2_3 = L1_3
    L1_3 = L1_3.get_sell_items
    L1_3 = L1_3(L2_3)
    L2_3 = assert
    L3_3 = A0_3.gold_label
    L2_3, L3_3 = L2_3(L3_3)
    return L1_3, L2_3, L3_3
  end
  
  L1_2.get_garbage_items = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3
    L1_3 = A0_3.get_garbage_items
    L1_3, L2_3 = L1_3(L2_3)
    if L1_3 then
      L3_3 = #L1_3
      if L3_3 ~= 0 then
        goto lbl_9
      end
    end
    do return end
    ::lbl_9::
    L3_3 = L9_1
    L4_3 = L1_3
    L5_3 = A0_3.category
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.show
    L6_3 = {}
    L6_3.mute = true
    L4_3(L5_3, L6_3)
    L3_3.drop_target = L2_3
    L3_3.drop_modal = A0_3
    L4_3 = application
    L4_3 = L4_3.thread
    L5_3 = L4_3
    L4_3 = L4_3.AddThread
    
    function L6_3()
      local L0_4, L1_4
      L0_4 = L3_3
      L1_4 = L0_4
      L0_4 = L0_4.wait_close
      L0_4(L1_4)
      L0_4 = L3_3.was_sell
      if not L0_4 then
        return
      end
    end
    
    L4_3(L5_3, L6_3)
  end
  
  L1_2.show_auto_sell_window = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    if A0_3 == "market" then
      L2_3 = require
      L3_3 = "window.shop.shop_market_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      return L2_3(L3_3)
    elseif A0_3 == "trade_ship" or A0_3 == "pirate_ship" then
      L2_3 = require
      L3_3 = "window.shop.shop_special_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      return L2_3(L3_3)
    elseif A0_3 == "expedition" then
      L2_3 = require
      L3_3 = "window.shop.shop_expedition_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      L4_3 = A1_3
      return L2_3(L3_3, L4_3)
    elseif A0_3 == "guild_expedition" then
      L2_3 = require
      L3_3 = "window.shop.shop_guild_expedition_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      L4_3 = A1_3
      return L2_3(L3_3, L4_3)
    elseif A0_3 == "spaceport" or A0_3 == "arena" or A0_3 == "dungeon" then
      L2_3 = require
      L3_3 = "window.shop.shop_currency_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      return L2_3(L3_3)
    elseif A0_3 == "islands" then
      L2_3 = require
      L3_3 = "window.shop.shop_islands_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      return L2_3(L3_3)
    elseif A0_3 == "tournament" then
      L2_3 = require
      L3_3 = "window.tournament.tournament_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = "shop"
      return L2_3(L3_3)
    elseif A0_3 == "relic" then
      L2_3 = require
      L3_3 = "window.relic.relic_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = "shop"
      return L2_3(L3_3)
    elseif A0_3 == "assignments" then
      L2_3 = require
      L3_3 = "window.shop.shop_assignments_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3
      return L2_3(L3_3)
    elseif A0_3 == "bastion" then
      L2_3 = require
      L3_3 = "window.bastion.bastion_modal"
      L2_3 = L2_3(L3_3)
      L3_3 = "shop"
      return L2_3(L3_3)
    elseif A0_3 == "titans" then
      L2_3 = require
      L3_3 = "window.shop.shop_titans_modal"
      L2_3 = L2_3(L3_3)
      return L2_3()
    elseif A0_3 == "hero_event" then
      L2_3 = require
      L3_3 = "window.shop.shop_he_modal"
      L2_3 = L2_3(L3_3)
      return L2_3()
    end
  end
  
  L1_2.get_market_modal = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2.baseclass
    L2_3 = L2_3.process_events
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.update_new
    L2_3(L3_3)
  end
  
  L1_2.process_events = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = A0_3
    L1_3 = A0_3.get_model
    L1_3 = L1_3(L2_3)
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3 = L2_3(L3_3)
    L4_3 = L1_3
    L3_3 = L1_3.get_paid_reset_price
    L5_3 = L2_3
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    L5_3 = L1_1.currency
    L5_3 = L5_3._tostring
    L5_3 = L5_3[L4_3]
    L7_3 = L1_3
    L6_3 = L1_3.paid_reset_available
    L8_3 = L2_3
    L6_3, L7_3 = L6_3(L7_3, L8_3)
    if not L6_3 then
      if L7_3 and 0 < L7_3 then
        L8_3 = L6_1.need_vip_level
        L9_3 = {}
        L10_3 = L0_1.format
        L11_3 = {}
        L12_3 = TRSTR
        L12_3 = L12_3["chest_info.NOT_ENOUGH_VIP_format"]
        L11_3.level = L7_3
        L11_3[1] = L12_3
        L10_3 = L10_3(L11_3)
        L9_3.text = L10_3
        L8_3(L9_3)
      end
      return
    end
    L8_3 = L3_1.instance
    L8_3 = L8_3.model
    L8_3 = L8_3.user
    L8_3 = L8_3.resources
    L8_3 = L8_3[L5_3]
    if L3_3 > L8_3 then
      L9_3 = "need_more_"
      L10_3 = L5_3
      L9_3 = L9_3 .. L10_3
      L10_3 = L6_1[L9_3]
      L11_3 = {}
      L11_3.cost = L3_3
      L10_3(L11_3)
      return
    end
    L9_3 = A0_3.root
    L10_3 = L9_3
    L9_3 = L9_3.findWidget
    L11_3 = "refresh"
    L9_3 = L9_3(L10_3, L11_3)
    L9_3.enabled = false
    L10_3 = A0_3
    L9_3 = A0_3.animate_refresh_items
    L11_3 = true
    L9_3(L10_3, L11_3)
  end
  
  L1_2.on_refresh_MouseButtonClick = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3 = L2_3(L3_3)
    L3_3 = L3_1.instance
    L3_3 = L3_3.model
    L3_3 = L3_3.user
    L3_3 = L3_3.pvp_arena
    L4_3 = L3_3
    L3_3 = L3_3.get_current_league_level
    L5_3 = L2_3
    L3_3, L4_3 = L3_3(L4_3, L5_3)
    if A1_3 > L4_3 then
      L5_3 = "need_arena_level"
      return L5_3
    end
  end
  
  L1_2.level_disable_check = L2_2
  return L1_2
end

return L17_1
