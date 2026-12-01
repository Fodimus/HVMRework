local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_info_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "ui.tab_page_base"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L10_1.name = "clanwar_donate_shop"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/clanwar/donate_shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._packs = L2_2
  L2_2 = {}
  A0_2._packs_wigets = L2_2
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.season_def
  A0_2.season = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L10_1.get_need_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_packs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_packs
  L1_2(L2_2)
end

L10_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_packs
  L1_2(L2_2)
end

L10_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L2_1.clanwar_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L4_1.donate_type
    L8_2 = L8_2.clanwar_offer
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._packs
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

L10_1.fill_packs = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = {}
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L4_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = L1_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.user
      L12_2 = L11_2
      L11_2 = L11_2.get_vip_bonus_gems
      L13_2 = L10_2.amount
      L11_2 = L11_2(L12_2, L13_2)
      L5_2 = L11_2
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.donate
  L7_2 = A3_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.gems_all
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 + L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  if 0 < L5_2 then
    L8_2 = L5_1.create_mini_reward_item
    L9_2 = L6_2
    L10_2 = {}
    L11_2 = L4_1.reward_type
    L11_2 = L11_2.gems
    L10_2.type = L11_2
    L10_2.amount = L5_2
    L11_2 = {}
    L11_2.x = 0
    L11_2.y = 2
    L12_2 = nil
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L7_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L3_1.setup_button_click
    L10_2 = L8_2
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.gems
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L9_2(L10_2, L11_2)
  end
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L4_1.extra_reward_type
    L14_2 = L14_2.rnd_clanwar_perk
    if L13_2 == L14_2 then
      L14_2 = L6_2
      L13_2 = L6_2.createWidget
      L15_2 = "Widget"
      L16_2 = "nx_clanwar_perk_28"
      L17_2 = MyGUI
      L17_2 = L17_2.IntCoord
      L18_2 = 1
      L19_2 = 1
      L20_2 = 28
      L21_2 = 28
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = MyGUI
      L18_2 = L18_2.Align
      L18_2 = L18_2()
      L19_2 = ""
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L14_2 = L8_1.fill_rnd_clanwar_perk
      L15_2 = L13_2
      L16_2 = {}
      L17_2 = L12_2.amount
      L16_2.amount = L17_2
      L17_2 = {}
      L17_2.disabled = nil
      L14_2(L15_2, L16_2, L17_2)
      L13_2.inheritsPick = false
      L13_2.needMouse = true
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
      L14_2 = L3_1.setup_button_click
      L15_2 = L13_2
      
      function L16_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = L9_1.get_reward_info
        L2_3 = {}
        L2_3.string_type = "rnd_clanwar_perk"
        L1_3 = L1_3(L2_3)
        if L1_3 then
          L2_3 = L1_3.title
          if L2_3 then
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.show_popup
            L4_3 = A0_3
            L5_3 = L1_3.title
            L2_3(L3_3, L4_3, L5_3)
          end
        end
      end
      
      L14_2(L15_2, L16_2)
    else
      L13_2 = L12_2.type
      L14_2 = L4_1.extra_reward_type
      L14_2 = L14_2.red_envelope
      if L13_2 == L14_2 then
        L14_2 = L6_2
        L13_2 = L6_2.createWidget
        L15_2 = "ImageWidget"
        L16_2 = "nx_offer_shop_reward_red_envelope_28"
        L17_2 = MyGUI
        L17_2 = L17_2.IntCoord
        L18_2 = 0
        L19_2 = 1
        L20_2 = 28
        L21_2 = 28
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L18_2 = MyGUI
        L18_2 = L18_2.Align
        L18_2 = L18_2()
        L19_2 = ""
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
        L14_2 = L2_1.red_envelope
        L14_2 = L14_2.by_id
        L15_2 = L12_2.id
        L14_2 = L14_2[L15_2]
        L15_2 = {}
        L16_2 = {}
        L17_2 = L4_1.red_envelope_type
        L17_2 = L17_2.rnd_clanwar_perk
        L16_2.reward_type = L17_2
        L17_2 = L14_2.count
        L16_2.amount = L17_2
        L17_2 = L12_2.id
        L16_2.id = L17_2
        L15_2.reward = L16_2
        L15_2.scale = 1
        L15_2.skin = "nx_item_29x27_text"
        L16_2 = L8_1.create_red_envelope_item
        L17_2 = L13_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
        L16_2 = L3_1.setup_button_click
        L17_2 = L13_2
        
        function L18_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = L7_1.get_red_envelope_text
          L2_3 = L15_2.reward
          L1_3 = L1_3(L2_3)
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L16_2(L17_2, L18_2)
      end
    end
  end
  L8_2 = L3_1.center_widgets_in_container_h
  L9_2 = L6_2
  L10_2 = L7_2
  L11_2 = nil
  L8_2(L9_2, L10_2, L11_2)
end

L10_1.create_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = 1
  L2_2 = A0_2._packs
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pack_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2._packs
      L6_2 = L6_2[L4_2]
      L7_2 = A0_2._packs_wigets
      L8_2 = L6_2.id
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = MyGUI
        L8_2 = L8_2.Gui
        L8_2 = L8_2.getInstancePtr
        L8_2 = L8_2()
        L9_2 = L8_2
        L8_2 = L8_2.destroyWidget
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
      L8_2 = MyGUI
      L8_2 = L8_2.LayoutManager
      L8_2 = L8_2.getInstancePtr
      L8_2 = L8_2()
      L9_2 = L8_2
      L8_2 = L8_2.loadLayout
      L10_2 = "ui/guild/clanwar/pack_item.layout"
      L11_2 = ""
      L12_2 = L5_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = L8_2[1]
      L9_2 = L2_1.donate
      L9_2 = L9_2.by_id
      L10_2 = L6_2.id
      L9_2 = L9_2[L10_2]
      L11_2 = A0_2
      L10_2 = A0_2.create_rewards
      L12_2 = L8_2
      L13_2 = L6_2.rewards
      L14_2 = L9_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = L6_1
      L11_2 = L10_2
      L10_2 = L10_2.get_localized_price
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "pack_btn"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.caption = L10_2
      L12_2 = L3_1.setup_button_click
      L13_2 = L11_2
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.buy_pack
          L3_3 = L6_2
          L4_3 = L8_2
          L1_3(L2_3, L3_3, L4_3)
        else
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_popup
          L3_3 = A0_3
          L4_3 = TRSTR
          L4_3 = L4_3["pair_chest.bought"]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L12_2(L13_2, L14_2)
      L13_2 = L8_2
      L12_2 = L8_2.findWidget
      L14_2 = "pack_icon"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = application
      L13_2 = L13_2.resources
      L14_2 = L13_2
      L13_2 = L13_2.GetDelayedImage
      L15_2 = "gamedata/art/clanwars/pack_"
      L16_2 = L4_2
      L17_2 = ".nxi"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.image = L13_2
      L14_2 = L8_2
      L13_2 = L8_2.findWidget
      L15_2 = "block_bg"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L13_2
      L13_2 = L13_2.eventMouseButtonPressed
      
      function L15_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = TRSTR
        L1_3 = L1_3["bastion.donate_shop.shop_hint"]
        L3_3 = A0_3
        L2_3 = A0_3.findWidget
        L4_3 = "pack_icon"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = L2_3
        L6_3 = L1_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L13_2(L14_2, L15_2)
      L13_2 = L1_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.clanwar_offers
      L14_2 = L6_2.id
      L13_2 = L13_2[L14_2]
      L15_2 = L13_2
      L14_2 = L13_2.get_available_count
      L14_2 = L14_2(L15_2)
      L15_2 = 0 < L14_2
      L11_2.stateSelected = L15_2
      L15_2 = A0_2._packs_wigets
      L16_2 = L6_2.id
      L15_2[L16_2] = L8_2
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = "item_name"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L6_2.id
      if L16_2 == 54513 then
        L16_2 = L7_1.get_legend_hero_color
        L16_2 = L16_2()
        if L16_2 then
          goto lbl_103
        end
      end
      L16_2 = ""
      ::lbl_103::
      L17_2 = L16_2
      L18_2 = TRSTR
      L19_2 = "fbiap."
      L20_2 = L9_2.fb_product_id
      L21_2 = ".title"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L18_2 = L18_2[L19_2]
      L17_2 = L17_2 .. L18_2
      L15_2.caption = L17_2
      L17_2 = L9_2.sale
      if L17_2 then
        L17_2 = L9_2.sale
        if 0 < L17_2 then
          L18_2 = L8_2
          L17_2 = L8_2.findWidget
          L19_2 = "benefit"
          L17_2 = L17_2(L18_2, L19_2)
          L17_2.visible = true
          L18_2 = L8_2
          L17_2 = L8_2.findWidget
          L19_2 = "x_label"
          L17_2 = L17_2(L18_2, L19_2)
          L18_2 = "x"
          L19_2 = L9_2.sale
          L18_2 = L18_2 .. L19_2
          L17_2.caption = L18_2
      end
      else
        L18_2 = L8_2
        L17_2 = L8_2.findWidget
        L19_2 = "benefit"
        L17_2 = L17_2(L18_2, L19_2)
        L17_2.visible = false
      end
      L18_2 = L8_2
      L17_2 = L8_2.findWidget
      L19_2 = "pack_descr"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = TRSTR
      L19_2 = "clanwar.pack_"
      L20_2 = L9_2.id
      L21_2 = ".descr"
      L19_2 = L19_2 .. L20_2 .. L21_2
      L18_2 = L18_2[L19_2]
      L17_2.caption = L18_2
    end
  end
end

L10_1.load_packs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = 1
  L2_2 = L2_1.clanwar_packs
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pack_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2._packs
      L6_2 = L6_2[L4_2]
      L7_2 = A0_2._packs_wigets
      L8_2 = L6_2.id
      L7_2 = L7_2[L8_2]
      L8_2 = L2_1.donate
      L8_2 = L8_2.by_id
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L6_1
      L10_2 = L9_2
      L9_2 = L9_2.get_localized_price
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "pack_btn"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.caption = L9_2
      L11_2 = L1_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.clanwar_offers
      L12_2 = L6_2.id
      L11_2 = L11_2[L12_2]
      L13_2 = L11_2
      L12_2 = L11_2.get_available_count
      L12_2 = L12_2(L13_2)
      L13_2 = 0 < L12_2
      L10_2.stateSelected = L13_2
      L14_2 = L7_2
      L13_2 = L7_2.findWidget
      L15_2 = "item_name"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L6_2.id
      if L14_2 == 54513 then
        L14_2 = L7_1.get_legend_hero_color
        L14_2 = L14_2()
        if L14_2 then
          goto lbl_55
        end
      end
      L14_2 = ""
      ::lbl_55::
      L15_2 = L14_2
      L16_2 = TRSTR
      L17_2 = "fbiap."
      L18_2 = L8_2.fb_product_id
      L19_2 = ".title"
      L17_2 = L17_2 .. L18_2 .. L19_2
      L16_2 = L16_2[L17_2]
      L15_2 = L15_2 .. L16_2
      L13_2.caption = L15_2
      L15_2 = L8_2.sale
      if L15_2 then
        L15_2 = L8_2.sale
        if 0 < L15_2 then
          L16_2 = L7_2
          L15_2 = L7_2.findWidget
          L17_2 = "benefit"
          L15_2 = L15_2(L16_2, L17_2)
          L15_2.visible = true
          L16_2 = L7_2
          L15_2 = L7_2.findWidget
          L17_2 = "x_label"
          L15_2 = L15_2(L16_2, L17_2)
          L16_2 = "x"
          L17_2 = L8_2.sale
          L16_2 = L16_2 .. L17_2
          L15_2.caption = L16_2
      end
      else
        L16_2 = L7_2
        L15_2 = L7_2.findWidget
        L17_2 = "benefit"
        L15_2 = L15_2(L16_2, L17_2)
        L15_2.visible = false
      end
    end
  end
end

L10_1.update_packs = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_offers
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L2_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A1_2.id
      L0_3 = L0_3[L1_3]
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.purchase_pack
      L3_3 = L0_3
      L4_3 = A2_2
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_pack
        L3_3 = A2_2
        L4_3 = A1_2
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  end
end

L10_1.buy_pack = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.clanwar_offers
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_available_count
  L5_2 = L5_2(L6_2)
  L6_2 = 0 < L5_2
  L3_2.stateSelected = L6_2
end

L10_1.update_pack = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.on_close = L11_1
return L10_1
