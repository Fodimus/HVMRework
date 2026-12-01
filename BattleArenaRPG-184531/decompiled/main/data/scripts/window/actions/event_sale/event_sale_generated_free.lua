local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.event_sale.event_sale_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.event_sale.event_sale_single_item"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.event_sale.event_sale_free"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.event_sale.event_sale_universal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.event_sale.event_sale_pet"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.event_sale.event_sale_sparks"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_cell_donate"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.utils"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L3_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A2_2.generate_type
  A0_2.generate_type = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.initialize
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  A0_2.window = A1_2
  L4_2 = A2_2.purchase_count
  A0_2.purchase_count = L4_2
  L4_2 = A2_2.silver_tickets
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.silver_tickets = L4_2
  L4_2 = A2_2.converter_stones
  A0_2.converter_stones = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_layout
  L4_2 = L4_2(L5_2)
  A0_2.layout = L4_2
  A0_2.height = 146
  A0_2.state = A3_2
  A0_2._origin_def = A2_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.instance
  L3_2 = A1_2.collection
  L4_2 = "_"
  L5_2 = A1_2.pack_id
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2._n = L3_2
  L3_2 = L2_2.model
  L3_2 = L3_2.event_sale_packs
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L5_2 = A0_2._n
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.reward = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.init_cell_class
  L5_2 = A0_2.reward
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.free_id
  if L3_2 then
    A0_2.def = A1_2
    L3_2 = A1_2.free_id
    A0_2.id = L3_2
  else
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.donate
    L5_2 = A1_2.product_id
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2
    L4_2 = L4_2.state
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L12_1._init
    L7_2 = A0_2
    L8_2 = A1_2.donate
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
    A0_2.config = A1_2
  end
end

L14_1.initialize = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.generate_type
  L3_2 = L1_1.generate_type
  L3_2 = L3_2.item
  if L2_2 == L3_2 then
    L2_2 = L4_1
    A0_2.cell_class = L2_2
  else
    L2_2 = A0_2.generate_type
    L3_2 = L1_1.generate_type
    L3_2 = L3_2.good_item
    if L2_2 == L3_2 then
      L2_2 = L4_1
      A0_2.cell_class = L2_2
    else
      L2_2 = A0_2.generate_type
      L3_2 = L1_1.generate_type
      L3_2 = L3_2.skin
      if L2_2 == L3_2 then
        L2_2 = L5_1
        A0_2.cell_class = L2_2
      end
    end
  end
  L2_2 = A1_2[1]
  L3_2 = L2_2.type
  L4_2 = L1_1.reward_type
  L4_2 = L4_2.skin
  if L3_2 == L4_2 then
    A0_2.reward = L2_2
  else
    L3_2 = L2_2.type
    L4_2 = L1_1.reward_type
    L4_2 = L4_2.item
    if L3_2 == L4_2 then
      L3_2 = L10_1.items
      L3_2 = L3_2.by_id
      L4_2 = L2_2.id
      L3_2 = L3_2[L4_2]
      L4_2 = L3_2.category
      L5_2 = L1_1.item_category_types
      L5_2 = L5_2.rune_spark
      L4_2 = L4_2 == L5_2
      if L4_2 then
        L5_2 = L11_1
        A0_2.cell_class = L5_2
      end
    else
      L3_2 = L2_2.type
      L4_2 = L1_1.reward_type
      L4_2 = L4_2.none
      if L3_2 == L4_2 then
        L3_2 = L2_2.tag
        if L3_2 == "common_soul_chest1" then
          A0_2.reward = L2_2
          L3_2 = L7_1
          A0_2.cell_class = L3_2
        end
      else
        L3_2 = L2_2.type
        L4_2 = L1_1.reward_type
        L4_2 = L4_2.pet_coins
        if L3_2 ~= L4_2 then
          L3_2 = L2_2.type
          L4_2 = L1_1.reward_type
          L4_2 = L4_2.pet_fragments
          if L3_2 ~= L4_2 then
            goto lbl_77
          end
        end
        L3_2 = L8_1
        A0_2.cell_class = L3_2
      end
    end
  end
  ::lbl_77::
end

L14_1.init_cell_class = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward
  L1_2 = L1_2.type
  L2_2 = L1_1.reward_type
  L2_2 = L2_2.skin
  if L1_2 == L2_2 then
    L1_2 = "ui/actions/event_sale/event_sale_skin.layout"
    return L1_2
  end
  L1_2 = "ui/actions/event_sale/event_sale_multi_items.layout"
  return L1_2
end

L14_1.get_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.event_sale
  L3_2 = L2_2
  L2_2 = L2_2.get_pack_def
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._origin_def
  L5_2 = L5_2.collection
  L6_2 = A0_2._origin_def
  L6_2 = L6_2.pack_id
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._origin_def = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.initialize
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L14_1.on_generate_update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.replace_widgets
  L1_2(L2_2)
  L1_2 = A0_2.cell_class
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.fill_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.cell_class
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "element_name_tb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.reward
  L2_2 = L2_2[1]
  if L2_2 then
    L3_2 = L2_2.type
    L4_2 = L1_1.extra_reward_type
    L4_2 = L4_2.rune_rnd
    if L3_2 == L4_2 then
      L3_2 = A0_2.generate_type
      L4_2 = L1_1.generate_type
      L4_2 = L4_2.item
      if L3_2 == L4_2 then
        L3_2 = TRSTR
        L3_2 = L3_2["purchase.30048.name"]
        L1_2.caption = L3_2
      else
        L3_2 = TRSTR
        L3_2 = L3_2["purchase.30049.name"]
        L1_2.caption = L3_2
      end
    else
      L3_2 = L2_2.type
      L4_2 = L1_1.reward_type
      L4_2 = L4_2.item
      if L3_2 == L4_2 then
        L3_2 = A0_2.generate_type
        L4_2 = L1_1.generate_type
        L4_2 = L4_2.item
        if L3_2 == L4_2 then
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30051.name"]
          L1_2.caption = L3_2
        else
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30052.name"]
          L1_2.caption = L3_2
        end
      else
        L3_2 = L2_2.type
        L4_2 = L1_1.reward_type
        L4_2 = L4_2.pet_coins
        if L3_2 ~= L4_2 then
          L3_2 = L2_2.type
          L4_2 = L1_1.reward_type
          L4_2 = L4_2.pet_fragments
          if L3_2 ~= L4_2 then
            goto lbl_71
          end
        end
        L3_2 = A0_2.generate_type
        L4_2 = L1_1.generate_type
        L4_2 = L4_2.item
        if L3_2 == L4_2 then
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30039.name"]
          L1_2.caption = L3_2
        else
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30040.name"]
          L1_2.caption = L3_2
        end
      end
    end
  end
  ::lbl_71::
  L3_2 = A0_2.reward
  L3_2 = L3_2.type
  L4_2 = L1_1.reward_type
  L4_2 = L4_2.skin
  if L3_2 == L4_2 then
    L3_2 = A0_2.reward
    L3_2 = L3_2.id
    L4_2 = L10_1.skins
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = L9_1.get_hero_name
    L6_2 = L4_2.hero_id
    L5_2 = L5_2(L6_2)
    L1_2.caption = L5_2
    L5_2 = L9_1.skin_type_to_color
    L6_2 = L4_2.type
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "free_tb"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = {}
    L8_2 = 7
    L9_2 = 12
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.position = L7_2
    L7_2 = L5_2
    L8_2 = L9_1.get_skin_name
    L9_2 = L4_2.id
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L6_2.caption = L7_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "skin_descr_info"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L13_1.setup_button_click
    L9_2 = L7_2
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      L0_3 = L10_1.skin_unlocks
      L0_3 = L0_3.by_id
      L1_3 = L3_2
      L0_3 = L0_3[L1_3]
      L1_3 = L0_1.format
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["hero_skin.action_popup"]
      L2_3.line_space = "\n"
      L2_3.color = "#0fe7ff"
      L4_3 = "#ffffff"
      L5_3 = L6_1.int_to_string
      L6_3 = L0_3.price
      L5_3 = L5_3(L6_3)
      L6_3 = TRSTR
      L7_3 = "icon_"
      L8_3 = L1_1.currency
      L9_3 = L0_3.currency
      L8_3 = L8_3[L9_3]
      L7_3 = L7_3 .. L8_3
      L6_3 = L6_3[L7_3]
      L4_3 = L4_3 .. L5_3 .. L6_3
      L2_3.skin_coins = L4_3
      L2_3[1] = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = A0_2.window
      L3_3 = L2_3
      L2_3 = L2_3.show_popup
      L4_3 = L7_2
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
    end
    
    L8_2(L9_2, L10_2)
  else
    L3_2 = A0_2.reward
    L3_2 = L3_2.type
    L4_2 = L1_1.reward_type
    L4_2 = L4_2.none
    if L3_2 == L4_2 then
      L3_2 = A0_2.reward
      L3_2 = L3_2.tag
      if L3_2 == "common_soul_chest1" then
        L3_2 = A0_2.generate_type
        L4_2 = L1_1.generate_type
        L4_2 = L4_2.item
        if L3_2 == L4_2 then
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30045.name"]
          L1_2.caption = L3_2
        else
          L3_2 = TRSTR
          L3_2 = L3_2["purchase.30046.name"]
          L1_2.caption = L3_2
        end
      end
    end
  end
end

L14_1.fill_common_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._origin_def
  L2_2 = L1_2.free_id
  if L2_2 then
  else
    L2_2 = L2_1.instance
    L3_2 = L2_2.model
    L3_2 = L3_2.event_sale_packs
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L5_2 = A0_2._n
    L6_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "icon_container"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = L3_2[1]
    L6_2 = {}
    L7_2 = 5
    L8_2 = 33
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = L5_2.type
    L8_2 = L1_1.reward_type
    L8_2 = L8_2.item
    if L7_2 == L8_2 then
      L7_2 = L10_1.items
      L7_2 = L7_2.by_id
      L8_2 = L5_2.id
      L7_2 = L7_2[L8_2]
      L8_2 = L7_2.category
      L9_2 = L1_1.item_category_types
      L9_2 = L9_2.rune_spark
      L8_2 = L8_2 == L9_2
      if L8_2 then
        L9_2 = MyGUI
        L9_2 = L9_2.LayoutManager
        L9_2 = L9_2.getInstancePtr
        L9_2 = L9_2()
        L10_2 = L9_2
        L9_2 = L9_2.loadLayout
        L11_2 = "ui/actions/event_sale/event_sale_pet_container.layout"
        L12_2 = ""
        L13_2 = L4_2
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
        L9_2 = L9_2[1]
        L4_2.position = L6_2
      end
    else
      L7_2 = L5_2.type
      L8_2 = L1_1.reward_type
      L8_2 = L8_2.none
      if L7_2 == L8_2 then
        L7_2 = L5_2.tag
        if L7_2 == "common_soul_chest1" then
          L7_2 = {}
          L8_2 = 10
          L9_2 = 20
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L4_2.position = L7_2
        end
      else
        L7_2 = L5_2.type
        L8_2 = L1_1.reward_type
        L8_2 = L8_2.pet_coins
        if L7_2 ~= L8_2 then
          L7_2 = L5_2.type
          L8_2 = L1_1.reward_type
          L8_2 = L8_2.pet_fragments
          if L7_2 ~= L8_2 then
            goto lbl_95
          end
        end
        L7_2 = MyGUI
        L7_2 = L7_2.LayoutManager
        L7_2 = L7_2.getInstancePtr
        L7_2 = L7_2()
        L8_2 = L7_2
        L7_2 = L7_2.loadLayout
        L9_2 = "ui/actions/event_sale/event_sale_pet_container.layout"
        L10_2 = ""
        L11_2 = L4_2
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
        L7_2 = L7_2[1]
        L8_2 = A0_2.root
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "descr_info"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
        L4_2.position = L6_2
        goto lbl_150
        ::lbl_95::
        L7_2 = L5_2.type
        L8_2 = L1_1.extra_reward_type
        L8_2 = L8_2.rune_rnd
        if L7_2 == L8_2 then
          L7_2 = MyGUI
          L7_2 = L7_2.LayoutManager
          L7_2 = L7_2.getInstancePtr
          L7_2 = L7_2()
          L8_2 = L7_2
          L7_2 = L7_2.loadLayout
          L9_2 = "ui/actions/event_sale/event_sale_rune_container.layout"
          L10_2 = ""
          L11_2 = L4_2
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
          L7_2 = L7_2[1]
          L7_2.visible = true
          L8_2 = {}
          L9_2 = 14
          L10_2 = 20
          L8_2[1] = L9_2
          L8_2[2] = L10_2
          L4_2.position = L8_2
        else
          L7_2 = L5_2.type
          L8_2 = L1_1.reward_type
          L8_2 = L8_2.paragon_mana
          if L7_2 ~= L8_2 then
            L7_2 = L5_2.type
            L8_2 = L1_1.reward_type
            L8_2 = L8_2.essence
            if L7_2 ~= L8_2 then
              goto lbl_150
            end
          end
          L7_2 = MyGUI
          L7_2 = L7_2.LayoutManager
          L7_2 = L7_2.getInstancePtr
          L7_2 = L7_2()
          L8_2 = L7_2
          L7_2 = L7_2.loadLayout
          L9_2 = "ui/actions/event_sale/event_sale_rune_container.layout"
          L10_2 = ""
          L11_2 = L4_2
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
          L7_2 = L7_2[1]
          L7_2.visible = false
          L9_2 = L4_2
          L8_2 = L4_2.setUserString
          L10_2 = "create_fireworks"
          L11_2 = L1_1.reward_type
          L11_2 = L11_2._tostring
          L12_2 = L5_2.type
          L11_2 = L11_2[L12_2]
          L8_2(L9_2, L10_2, L11_2)
          L9_2 = L4_2
          L8_2 = L4_2.setUserString
          L10_2 = "item_amount"
          L11_2 = L5_2.amount
          L8_2(L9_2, L10_2, L11_2)
          L4_2.position = L6_2
        end
      end
    end
  end
  ::lbl_150::
end

L14_1.replace_widgets = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.get_popup_text
  L2_2 = A0_2
  return L1_2(L2_2)
end

L14_1.get_popup_text = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.event_sale_packs
  L4_2 = A0_2._n
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  if L4_2 then
    L4_2 = A1_2.model
    L4_2 = L4_2.donate
    L5_2 = A0_2.def
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    L6_2 = L4_2
    L5_2 = L4_2.state
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_localized_price
    L6_2(L7_2)
    L6_2 = L1_1.donate_state
    L6_2 = L6_2.available
    if L5_2 == L6_2 then
      L6_2 = A0_2.purchase_count
      if not L6_2 then
        L6_2 = 1
      end
      L8_2 = L4_2
      L7_2 = L4_2.get_purchases_from
      L9_2 = L3_2.generated_at
      L7_2 = L7_2(L8_2, L9_2)
      if L6_2 <= L7_2 then
        L8_2 = L1_1.donate_state
        L5_2 = L8_2.disabled
      end
    end
    A0_2.state = L5_2
    L7_2 = L4_2
    L6_2 = L4_2.gems_all
    L6_2 = L6_2(L7_2)
    A0_2.gems_all = L6_2
  end
  L4_2 = A0_2.def
  L4_2 = L4_2.free_id
  if L4_2 then
    L4_2 = A1_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.event_sale
    L5_2 = L4_2
    L4_2 = L4_2.avalible_free
    L6_2 = A0_2.id
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = L1_1.donate_state
      L4_2 = L4_2.available
      if L4_2 then
        goto lbl_57
      end
    end
    L4_2 = L1_1.donate_state
    L4_2 = L4_2.disabled
    ::lbl_57::
    A0_2.state = L4_2
  end
end

L14_1.update_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.def
  L1_2 = L1_2.free_price
  if 0 < L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_available
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L2_1.instance
      L2_2 = A0_2.def
      L3_2 = L1_2.model
      L3_2 = L3_2.event_sale_packs
      L4_2 = L3_2
      L3_2 = L3_2.get_free_price
      L5_2 = A0_2._n
      L6_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = L1_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.resources
      L4_2 = L4_2.gems
      L5_2 = L3_2 or L5_2
      if not L3_2 then
        L5_2 = A0_2.def
        L5_2 = L5_2.free_price
      end
      if L4_2 < L5_2 then
        L6_2 = L9_1.colors
        L6_2 = L6_2.insufficient
        if L6_2 then
          goto lbl_32
        end
      end
      L6_2 = "#ffffff"
      ::lbl_32::
      L7_2 = L6_2
      L8_2 = L6_1.int_to_string
      L9_2 = L5_2
      L8_2 = L8_2(L9_2)
      L9_2 = "#ffffff"
      L10_2 = TRSTR
      L10_2 = L10_2.icon_gems
      L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
      return L7_2
  end
  else
    L2_2 = A0_2
    L1_2 = A0_2.is_available
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = TRSTR
      L1_2 = L1_2.take
      if L1_2 then
        goto lbl_52
      end
    end
    L1_2 = TRSTR
    L1_2 = L1_2["islands.chest.got"]
    ::lbl_52::
    return L1_2
  end
end

L14_1.get_price_caption = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.free_id
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.free_price
    if 0 < L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.buy_free_if_available
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_available
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.on_purchase_item
      L4_2 = A0_2
      L5_2 = A1_2
      L2_2(L3_2, L4_2, L5_2)
    else
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.show_popup
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "price_tb"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L5_2 = L5_2["action.event_sale.bought.popup"]
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L14_1.on_icon_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.free_id
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.free_price
    if 0 < L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.buy_free_if_available
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  else
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "price_tb"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.stateSelected
    if L2_2 then
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.on_purchase_item
      L4_2 = A0_2
      L5_2 = A1_2
      L2_2(L3_2, L4_2, L5_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.show_price_popup
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "price_tb"
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L14_1.on_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L5_1.try_buy
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.show_popup
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "price_tb"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["action.event_sale.bought.popup"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L14_1.buy_free_if_available = L15_1
return L14_1
