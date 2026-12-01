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
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.shop.shop_purchase_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "event_shop_purchase_modal"
L11_1.parent_visible = true
L12_1 = L9_1.create_info_caption
L11_1.create_info_caption = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.init_item_data
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2.layout = "ui/shop/simple_cell/purchase_window.layout"
  L3_2 = A2_2.category
  A0_2.category = L3_2
  A0_2.shop_model = A2_2
  A0_2.time = 1
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.item_data = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.get_def
  L2_2 = L2_2(L3_2)
  A0_2.item_def = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.get_reward_type
  L2_2 = L2_2(L3_2)
  A0_2.item_type = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_count
  L2_2 = L2_2(L3_2)
  A0_2.item_amount = L2_2
  A0_2._wnd_type = "res"
  L2_2 = A0_2.item_type
  L3_2 = L6_1.extra_reward_type
  L3_2 = L3_2.item
  if L2_2 == L3_2 then
    A0_2._wnd_type = "item"
    L2_2 = L2_1.items
    L2_2 = L2_2.by_id
    L3_2 = A0_2.item_data
    L4_2 = L3_2
    L3_2 = L3_2.get_id
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2[L3_2]
    L3_2 = L2_2.category
    L4_2 = L6_1.item_category_types
    L4_2 = L4_2.soul_stone
    if L3_2 == L4_2 then
      A0_2._wnd_type = "soul_stone"
      L3_2 = L2_1
      L4_2 = L3_2
      L3_2 = L3_2.get_hero_with_stone
      L5_2 = L2_2.id
      L3_2 = L3_2(L4_2, L5_2)
      A0_2.hero_def = L3_2
    end
  else
    L2_2 = A0_2.item_type
    L3_2 = L6_1.extra_reward_type
    L3_2 = L3_2.skin
    if L2_2 == L3_2 then
      A0_2._wnd_type = "skin"
    end
  end
end

L11_1.init_item_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = 0
    L3_2 = L3_1.instance
    L4_2 = A0_2.shop_model
    L5_2 = L4_2
    L4_2 = L4_2.lost_time
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2, L7_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 <= 0 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
    end
  end
  A0_2.time = L2_2
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_price
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.item_data
  L2_2 = L1_2
  L1_2 = L1_2.can_afford
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = L4_1.colors
  L2_2 = L2_2.insufficient
  ::lbl_11::
  L3_2 = "icon_"
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_currency_name
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "price_item"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "lable"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["chest_info.simple.purchase_format"]
  L8_2 = L2_2
  L9_2 = L7_1.int_to_string
  L10_2 = A0_2.item_data
  L11_2 = L10_2
  L10_2 = L10_2.get_price
  L10_2, L11_2 = L10_2(L11_2)
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.cost = L8_2
  L8_2 = "#ffffff"
  L9_2 = TRSTR
  L9_2 = L9_2[L3_2]
  L8_2 = L8_2 .. L9_2
  L6_2.resource = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "accept"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.stateSelected = L1_2
  L6_2 = A0_2._wnd_type
  if L6_2 ~= "soul_stone" then
    L6_2 = A0_2._wnd_type
    if not (L6_2 == "item" and L1_2) then
      goto lbl_65
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_current_count
  L6_2 = L6_2(L7_2)
  L7_2 = L6_1.item_count_limit
  L7_2 = L6_2 < L7_2
  L5_2.stateSelected = L7_2
  ::lbl_65::
end

L11_1.setup_price = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.item_type
  L2_2 = L6_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L4_1.get_item_name
    L2_2 = A0_2.item_data
    L3_2 = L2_2
    L2_2 = L2_2.get_id
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
    return L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  else
    L1_2 = A0_2.item_type
    L2_2 = L6_1.reward_type
    L2_2 = L2_2.skin
    if L1_2 == L2_2 then
      L1_2 = A0_2.item_data
      L2_2 = L1_2
      L1_2 = L1_2.get_id
      L1_2 = L1_2(L2_2)
      L2_2 = L2_1.skins
      L2_2 = L2_2.by_id
      L2_2 = L2_2[L1_2]
      L3_2 = L4_1.skin_type_to_color
      L4_2 = L2_2.type
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L5_2 = L4_1.get_skin_name
      L6_2 = L1_2
      L5_2 = L5_2(L6_2)
      L4_2 = L4_2 .. L5_2
      return L4_2
    else
      L1_2 = A0_2.item_type
      L2_2 = L6_1.extra_reward_type
      L2_2 = L2_2.none
      if L1_2 == L2_2 then
        L1_2 = A0_2.item_def
        if L1_2 ~= "" then
      end
      else
        L1_2 = A0_2.item_type
        L2_2 = L6_1.extra_reward_type
        L2_2 = L2_2.skin_coins
        if L1_2 == L2_2 then
          L1_2 = TRSTR
          L1_2 = L1_2["hero_skin.skin_signs"]
          return L1_2
        else
          L1_2 = L6_1.extra_reward_type
          L1_2 = L1_2._tostring
          L2_2 = A0_2.item_type
          L1_2 = L1_2[L2_2]
          L2_2 = TRSTR
          L2_2 = L2_2[L1_2]
          return L2_2
        end
      end
    end
  end
  L1_2 = ""
  return L1_2
end

L11_1.get_item_name = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.item_type
  L2_2 = L6_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = A0_2._wnd_type
    if L1_2 == "soul_stone" then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "item_container"
      L1_2 = L1_2(L2_2, L3_2)
      if L1_2 then
        goto lbl_19
      end
    end
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "res_container"
    L1_2 = L1_2(L2_2, L3_2)
    ::lbl_19::
    L1_2.visible = true
    L2_2 = {}
    L3_2 = A0_2.item_data
    L4_2 = L3_2
    L3_2 = L3_2.get_id
    L3_2 = L3_2(L4_2)
    L2_2.id = L3_2
    L3_2 = A0_2.item_def
    L3_2 = L3_2.amount
    L2_2.amount = L3_2
    L3_2 = L5_1.fill_layout
    L4_2 = L1_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L1_2 = A0_2.item_type
    L2_2 = L6_1.extra_reward_type
    L2_2 = L2_2.skin
    if L1_2 == L2_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "skin_container"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
      L2_2 = {}
      L3_2 = A0_2.item_data
      L4_2 = L3_2
      L3_2 = L3_2.get_id
      L3_2 = L3_2(L4_2)
      L2_2.id = L3_2
      L3_2 = A0_2.item_def
      L3_2 = L3_2.amount
      L2_2.amount = L3_2
      L3_2 = L5_1.fill_skin
      L4_2 = L1_2
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    else
      L1_2 = A0_2.item_type
      L2_2 = L6_1.extra_reward_type
      L2_2 = L2_2.none
      if L1_2 == L2_2 then
        L1_2 = A0_2.item_def
        if L1_2 ~= "" then
      end
      else
        L1_2 = A0_2.root
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "res_container"
        L1_2 = L1_2(L2_2, L3_2)
        L1_2.visible = true
        L2_2 = {}
        L3_2 = L6_1.extra_reward_type
        L3_2 = L3_2._tostring
        L4_2 = A0_2.item_type
        L3_2 = L3_2[L4_2]
        L2_2.resource_name = L3_2
        L3_2 = A0_2.item_def
        L3_2 = L3_2.amount
        L2_2.amount = L3_2
        L3_2 = L5_1.resource_cell
        L4_2 = L1_2
        L5_2 = L2_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L11_1.setup_item = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.item_type
  L2_2 = L6_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.inventory
    L2_2 = L1_2
    L1_2 = L1_2.get_items_count
    L3_2 = A0_2.item_data
    L4_2 = L3_2
    L3_2 = L3_2.get_id
    L3_2, L4_2 = L3_2(L4_2)
    return L1_2(L2_2, L3_2, L4_2)
  end
end

L11_1.get_current_count = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L3_2 = A0_2
  L2_2 = A0_2.get_item_name
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_item
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_price
  L1_2(L2_2)
end

L11_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._wnd_type
  if L1_2 == "soul_stone" then
    L2_2 = A0_2
    L1_2 = A0_2.fill_soul_stone
    L1_2(L2_2)
  else
    L1_2 = A0_2._wnd_type
    if L1_2 == "skin" then
      L2_2 = A0_2
      L1_2 = A0_2.fill_skin
      L1_2(L2_2)
    else
      L1_2 = A0_2._wnd_type
      if L1_2 == "item" then
        L2_2 = A0_2
        L1_2 = A0_2.fill_item
        L1_2(L2_2)
      else
        L1_2 = A0_2._wnd_type
        if L1_2 == "res" then
          L2_2 = A0_2
          L1_2 = A0_2.fill_resource
          L1_2(L2_2)
        end
      end
    end
  end
end

L11_1.fill_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.extra_reward_type
  L1_2 = L1_2._tostring
  L2_2 = A0_2.item_type
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "description"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "resource."
  L5_2 = L1_2
  L6_2 = ".description"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
end

L11_1.fill_resource = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "description"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.get_item_descr
  L4_2 = A0_2.item_data
  L5_2 = L4_2
  L4_2 = L4_2.get_id
  L4_2, L5_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.caption = L3_2
end

L11_1.fill_item = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.get_skin_full_descr
  L3_2 = A0_2.item_data
  L4_2 = L3_2
  L3_2 = L3_2.get_id
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
end

L11_1.fill_skin = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_stones_for_evolve
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L5_2 = L1_2
      L4_2 = L1_2.findWidget
      L6_2 = "description"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L0_1.format
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["shop.hero.evolution_info"]
      L8_2 = L2_2.stars
      L8_2 = L8_2 + 1
      L6_2.stars = L8_2
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      L4_2.caption = L5_2
    else
      L5_2 = L1_2
      L4_2 = L1_2.findWidget
      L6_2 = "description"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L5_2 = L5_2["shop.hero.evolution_max"]
      L4_2.caption = L5_2
    end
  else
    L4_2 = L1_2
    L3_2 = L1_2.findWidget
    L5_2 = "description"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L4_1.get_item_descr
    L5_2 = A0_2.item_data
    L6_2 = L5_2
    L5_2 = L5_2.get_id
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L3_2.caption = L4_2
  end
end

L11_1.fill_soul_stone = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L8_2 = A6_2
  L7_2 = A6_2.createWidget
  L9_2 = "TextBox"
  L10_2 = "nx_label_h3"
  L11_2 = MyGUI
  L11_2 = L11_2.IntCoord
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = A3_2
  L15_2 = A4_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2()
  L13_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.setProperty
  L10_2 = "TextAlign"
  L11_2 = "Left VCenter"
  L8_2(L9_2, L10_2, L11_2)
  return L7_2
end

L11_1.create_text = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_purchase_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.on_accept_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.item_data
    L3_2 = L2_2
    L2_2 = L2_2.can_afford
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = "need_more_"
      L3_2 = A0_2.item_data
      L4_2 = L3_2
      L3_2 = L3_2.get_currency_name
      L3_2 = L3_2(L4_2)
      L2_2 = L2_2 .. L3_2
      L2_2 = L10_1[L2_2]
      L3_2 = {}
      L4_2 = A0_2.item_data
      L5_2 = L4_2
      L4_2 = L4_2.get_price
      L4_2 = L4_2(L5_2)
      L3_2.cost = L4_2
      L2_2(L3_2)
      return
    end
    A0_2.purchased = true
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  else
    L2_2 = A0_2.popup
    if not L2_2 then
      L2_2 = L8_1
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/common/baloon_title.layout"
      L6_2 = ""
      L7_2 = A0_2.root
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L2_2 = L2_2(L3_2)
      A0_2.popup = L2_2
    end
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["shop.purchase.popup.item_limit"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L11_1.on_purchase_click = L12_1
return L11_1
