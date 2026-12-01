local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.offers_shop.content_base"
L3_1, L4_1, L5_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1, L5_1)
L3_1 = {}
L4_1 = require
L5_1 = "window.offers_shop.content_guild_boss"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_guild_boss_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_offer_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_hero_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_offer_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_energy_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_offer_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_sign_coins_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_pets"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_pets_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_runes"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_rune_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_paragon_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_paragon_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_treasure_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_treasure_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_equality_arena"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_eq_arena_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_rustore_pack"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_rustore_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_hero_event"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_he_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_titans_arena"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_ta_pack = L4_1
L4_1 = require
L5_1 = "window.offers_shop.content_depths_chaos"
L4_1 = L4_1(L5_1)
L3_1.offer_shop_dc_pack = L4_1
L2_1.collection = L3_1
L2_1.name = "packs_collection"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.action_name = "packs_collection"
  L2_2 = {}
  A0_2.actions = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "content_page"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._root = L2_2
  L2_2 = A1_2.item_popup
  A0_2.item_popup = L2_2
end

L2_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.actions
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.resize_select_btn
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      break
    end
  end
end

L2_1.resize_select_btn = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["special_offers.modal_caption"]
  return L1_2
end

L2_1.get_name = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.collection
  L2_2 = L2_2[A1_2]
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L2_1.in_collect = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = A0_2.collection
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2.model
    L9_2 = L9_2.actions
    L10_2 = L9_2
    L9_2 = L9_2.get
    L11_2 = L7_2
    L12_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = nil
    L11_2 = L9_2.active
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.add_action
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L10_2 = L9_2.end_at
    else
      L12_2 = A0_2
      L11_2 = A0_2.delete_action
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L10_2 = L9_2.start_at
    end
    if L10_2 and (not L1_2 or L1_2 > L10_2) then
      L1_2 = L10_2
    end
  end
  A0_2.next_time = L1_2
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.actions
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.order
    L3_3 = A1_3.order
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.order
      L3_3 = A1_3.order
      L2_3 = L2_3 > L3_3
      return L2_3
    else
      L2_3 = A0_3.time_left
      L3_3 = A1_3.time_left
      if L2_3 == L3_3 then
        L2_3 = A0_3.same_time_order
        L3_3 = A1_3.same_time_order
        L2_3 = L2_3 < L3_3
        return L2_3
      else
        L2_3 = A0_3.time_left
        L3_3 = A1_3.time_left
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    end
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.actions
  L4_2 = #L4_2
  L4_2 = 0 < L4_2
  return L4_2
end

L2_1.chect_active_actions = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ipairs
  L4_2 = A0_2.actions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.process_update
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.process_update
      L10_2 = A1_2
      L11_2 = A2_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L2_1.process_update = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.process_events
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.process_events
      L9_2 = A1_2
      L7_2(L8_2, L9_2)
    end
  end
end

L2_1.process_events = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = ipairs
  L5_2 = A0_2.actions
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.process
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.process
      L11_2 = A1_2
      L12_2 = A2_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = L8_2.time_left
      if L9_2 then
        L9_2 = L8_2.time_left
        if L3_2 > L9_2 then
          L3_2 = L8_2.time_left
        end
      end
    end
  end
  L4_2 = math
  L4_2 = L4_2.huge
  if L3_2 < L4_2 then
    A0_2.time_left = L3_2
  end
end

L2_1.process = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_new
    if L7_2 and not L1_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_new
      L7_2 = L7_2(L8_2)
      L1_2 = L7_2
    end
  end
  return L1_2
end

L2_1.is_new = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.on_purcased = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_new
    if L7_2 and not L1_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_new
      L7_2 = L7_2(L8_2)
      L1_2 = L7_2
    end
  end
  return L1_2
end

L2_1.check_sale = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.get_sale_end = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L2_1.get_products = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.update_sale_state = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.actions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fill_data
    L6_2(L7_2)
  end
end

L2_1.fill_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.setup_offers_page
    L7_2 = L7_2(L8_2)
    if not L1_2 then
      L1_2 = L7_2
    end
  end
  return L1_2
end

L2_1.setup_offers_page = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = 0
  return L3_2
end

L2_1.setup_timer = L4_1

function L4_1(A0_2, A1_2, A2_2)
end

L2_1.update_timer = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L2_1.get_sub_items_count = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_collection_panel"
  return L1_2
end

L2_1.get_list_skin = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_list_skin
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._window
  L2_2 = L2_2.products_scroll
  L3_2 = L2_2
  L2_2 = L2_2.createWidget
  L4_2 = "Widget"
  L5_2 = L1_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = 370
  L10_2 = 100
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L8_2 = "Top Left"
  L7_2 = L7_2(L8_2)
  L8_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.inheritsPick = true
  return L2_2
end

L2_1.create_list_container = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.is_new
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L1_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = ipairs
    L3_2 = A0_2.actions
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L1_1.instance
      L8_2 = L7_2
      L7_2 = L7_2.set_user_profile_data
      L9_2 = "last_view_time_"
      L10_2 = L6_2.short_name
      L9_2 = L9_2 .. L10_2
      L10_2 = L1_2
      L7_2(L8_2, L9_2, L10_2)
      L6_2.time_last_view = L1_2
    end
    L2_2 = A0_2._select_widget
    if L2_2 then
      L2_2 = A0_2._select_widget
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "notification"
      L2_2 = L2_2(L3_2, L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.is_new
      L3_2 = L3_2(L4_2)
      L2_2.visible = L3_2
    end
  end
end

L2_1.update_notification_state = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 0
  L3_2 = A0_2._container
  L3_2.visible = true
  L3_2 = A0_2._root
  L3_2.visible = true
  L3_2 = ipairs
  L4_2 = A0_2.actions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.update_content
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L2_2 = L8_2
  end
  L3_2 = A0_2._container
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = A0_2._container
  L5_2 = L5_2.left
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L3_2 = A0_2._container
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2._container
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2._root
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2._container
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  A1_2 = A1_2 + L2_2
  return A1_2
end

L2_1.update_content = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.actions
  L1_2 = #L1_2
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.is_visible = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.action_name
    L8_2 = A1_2.name
    if L7_2 == L8_2 then
      return
    end
  end
  L2_2 = A1_2.name
  L2_2 = L3_1[L2_2]
  L3_2 = L2_2
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.name
  L3_2.action_name = L4_2
  L4_2 = A0_2.actions
  L4_2 = #L4_2
  L3_2.same_time_order = L4_2
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.actions
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L2_1.add_action = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.action_name
    L8_2 = A1_2.name
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2.actions
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
      return
    end
  end
end

L2_1.delete_action = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.on_purchase_item
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L2_1.on_purchase_item = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.get_scroll_target
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = false
  if A1_2 then
    L5_2 = ipairs
    L6_2 = A0_2.actions
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.action_name
      if L10_2 ~= A1_2 then
        L10_2 = L9_2._container
        L10_2 = L10_2.size
        L10_2 = L10_2.height
        L3_2 = L3_2 + L10_2
      else
        L4_2 = true
        break
      end
    end
  end
  L5_2 = L3_2 or L5_2
  if not L4_2 or not L3_2 then
    L5_2 = 0
  end
  L5_2 = L2_2 + L5_2
  return L5_2
end

L2_1.get_scroll_target = L4_1
return L2_1
