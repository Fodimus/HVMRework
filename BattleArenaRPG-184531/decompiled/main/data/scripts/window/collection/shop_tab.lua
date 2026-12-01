local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "ui.tab_page_base"
L11_1, L12_1, L13_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1, L13_1)
L10_1.name = "shop"
L11_1 = "collection"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/collection/shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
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
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.current_season
  A0_2.season = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.free_cards_ready
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L10_1.get_need_notification = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.current_season
  L5_2 = A0_2
  L4_2 = A0_2.align_widgets
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_pass
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_free
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_shop
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.video_ad
  L5_2 = L4_2
  L4_2 = L4_2.is_enabled
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_video
    L4_2(L5_2)
  end
end

L10_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pass_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/collection/collection_pass_"
  L7_2 = A0_2.season
  L7_2 = L7_2.pass_reskin
  L8_2 = ".nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "collection."
  L6_2 = A0_2.season
  L6_2 = L6_2.pass_reskin
  L7_2 = "_pass_name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "activate"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.has_donate_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.changeWidgetSkin
    L6_2 = "nx_common_green_button"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2["collection.rewards"]
    L3_2.caption = L4_2
  else
    L5_2 = L3_2
    L4_2 = L3_2.changeWidgetSkin
    L6_2 = "nx_common_gold_button"
    L4_2(L5_2, L6_2)
    L4_2 = TRSTR
    L4_2 = L4_2.ACTIVATE
    L3_2.caption = L4_2
  end
  L4_2 = L4_1.setup_button_click
  L5_2 = L3_2
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.setup_button_click
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pass"
  L5_2 = L5_2(L6_2, L7_2)
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L10_1.fill_pass = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_collection_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L10_1.pass_click = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "free_cards_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.get_collection_reskin_image
  L4_2 = "triple_cards_timer"
  L5_2 = A0_2.season
  L5_2 = L5_2.card_reskin
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass_badge"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.get_collection_reskin_image
  L4_2 = "icon_pass"
  L5_2 = A0_2.season
  L5_2 = L5_2.pass_reskin
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L2_2 = TRSTR
  L3_2 = "icon_collection_item_"
  L4_2 = A0_2.season
  L4_2 = L4_2.card_reskin
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "free_info_top"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = "x"
  L6_2 = L3_1.collection_settings
  L6_2 = L6_2.pass_daily_cards_count
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "free_info_bottom"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["collection.free_time"]
  L7_2 = L3_1.collection_settings
  L7_2 = L7_2.daily_cards_time
  L5_2.hour = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = L4_1.setup_button_click
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "free_cards"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L2_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.server_time
    L0_3 = L0_3(L1_3)
    L1_3 = L0_1.format
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["collection.free_cards.hint_no_active"]
    L4_3 = L3_1.collection_settings
    L4_3 = L4_3.daily_cards_time
    L2_3.hour = L4_3
    L4_3 = TRSTR
    L5_3 = "collection."
    L6_3 = A0_2.season
    L6_3 = L6_3.pass_reskin
    L7_3 = "_pass_name"
    L5_3 = L5_3 .. L6_3 .. L7_3
    L4_3 = L4_3[L5_3]
    L2_3.pass = L4_3
    L2_3[1] = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = A1_2
    L3_3 = L2_3
    L2_3 = L2_3.has_donate_pass
    L4_3 = L0_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L2_3 = L0_1.format
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["collection.free_cards.hint"]
      L5_3 = L3_1.collection_settings
      L5_3 = L5_3.daily_cards_time
      L3_3.hour = L5_3
      L3_3[1] = L4_3
      L2_3 = L2_3(L3_3)
      L1_3 = L2_3
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_poppup
    L4_3 = A0_2.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "free_cards_icon"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_free
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L10_1.fill_free = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "open_free"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "free_info_descr1"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "free_info_descr2"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_badge"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "notification"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.has_donate_pass
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L3_2.visible = false
    L4_2.visible = true
    L5_2.visible = true
    L6_2.visible = true
    L7_2.visible = false
    L8_2 = TRSTR
    L8_2 = L8_2["collection.need_pass"]
    L4_2.caption = L8_2
    L8_2 = "#f9da0c"
    L9_2 = TRSTR
    L10_2 = "collection."
    L11_2 = A0_2.season
    L11_2 = L11_2.pass_reskin
    L12_2 = "_pass_name"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L8_2 = L8_2 .. L9_2
    L5_2.caption = L8_2
  else
    L9_2 = A1_2
    L8_2 = A1_2.free_cards_ready
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L3_2.visible = true
      L4_2.visible = false
      L5_2.visible = false
      L6_2.visible = false
      L7_2.visible = true
      L8_2 = L4_1.setup_button_click
      L9_2 = L3_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_cards_pack
        L0_3(L1_3)
      end
      
      L8_2(L9_2, L10_2)
    else
      L3_2.visible = false
      L4_2.visible = true
      L5_2.visible = true
      L7_2.visible = false
      L9_2 = A1_2
      L8_2 = A1_2.next_free_cards_at
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2 - L2_2
      L9_2 = TRSTR
      L9_2 = L9_2["collection.timer"]
      L4_2.caption = L9_2
      L9_2 = "#5cc6ff"
      L10_2 = L6_1.timediff_tostring
      L11_2 = L8_2
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L5_2.caption = L9_2
    end
  end
end

L10_1.update_free = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "shop_cards_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.get_collection_reskin_image
  L6_2 = "triple_cards"
  L7_2 = A0_2.season
  L7_2 = L7_2.card_reskin
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L4_2 = TRSTR
  L5_2 = "icon_collection_item_"
  L6_2 = A0_2.season
  L6_2 = L6_2.card_reskin
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "shop_info"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L7_2 = "x"
  L8_2 = L3_1.collection_settings
  L8_2 = L8_2.pack_cards_count
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "buy_button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_collection_cards_reset_cost
  L9_2 = L2_2
  L8_2 = L2_2.server_time
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if L3_2 < L6_2 then
    L7_2 = L9_1.colors
    L7_2 = L7_2.insufficient
    if L7_2 then
      goto lbl_49
    end
  end
  L7_2 = ""
  ::lbl_49::
  L8_2 = L7_2
  L9_2 = L1_1.int_to_string
  L10_2 = L6_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L11_2 = TRSTR
  L11_2 = L11_2.icon_gems
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2.caption = L8_2
  L8_2 = L4_1.setup_button_click
  L9_2 = L5_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_cards_click
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L4_1.setup_button_click
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "shop_cards"
  L9_2 = L9_2(L10_2, L11_2)
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L0_1.format
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["collection.shop_cards.hint"]
    L3_3 = L3_1.collection_settings
    L3_3 = L3_3.pack_cards_count
    L1_3.count = L3_3
    L1_3[1] = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_poppup
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "shop_cards_icon"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L8_2(L9_2, L10_2)
end

L10_1.fill_shop = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "video_cards_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.get_collection_reskin_image
  L5_2 = "unknown_card"
  L6_2 = A0_2.season
  L6_2 = L6_2.card_reskin
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "video_info_top"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["collection.video_card"]
  L7_2 = TRSTR
  L8_2 = "icon_collection_item_"
  L9_2 = A0_2.season
  L9_2 = L9_2.card_reskin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L5_2.card = L7_2
  L5_2.count = 1
  L8_2 = L2_2
  L7_2 = L2_2.get_def_video_views_count
  L7_2 = L7_2(L8_2)
  L5_2.view = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = L4_1.setup_button_click
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "video_ad"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_poppup
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "video_cards_icon"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = TRSTR
    L3_3 = L3_3["collection.video_cards.hint"]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "ad_view_ad"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "open_video"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.has_ads_subsription
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.video_cards_ready
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L3_2.visible = false
    if not L5_2 then
      L4_2.visible = true
      L6_2 = L4_1.setup_button_click
      L7_2 = L4_2
      
      function L8_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_video_cards
        L0_3(L1_3)
      end
      
      L6_2(L7_2, L8_2)
    end
  else
    L3_2.visible = true
    L4_2.visible = false
    L6_2 = L2_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.video_ad
    L7_2 = L11_1
    L6_2 = L6_2[L7_2]
    L8_2 = L6_2
    L7_2 = L6_2.get_used_count
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.def
    L8_2 = L8_2.count
    if L7_2 < L8_2 then
      A0_2.video_timer = nil
      L9_2 = nil
      if L5_2 then
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = "#{icon_camera}"
        L13_2 = " "
        L14_2 = TRSTR
        L14_2 = L14_2["month_bonus_chest.get"]
        L12_2 = L12_2 .. L13_2 .. L14_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L9_2 = L10_2
      else
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["video_ad.view"]
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L9_2 = L10_2
      end
      L3_2.caption = L9_2
    else
      A0_2.video_timer = true
      L10_2 = A0_2
      L9_2 = A0_2.get_video_time
      L9_2 = L9_2(L10_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = "#{icon_camera}"
      L13_2 = " "
      L14_2 = L6_1.timediff_tostring
      L15_2 = L9_2
      L14_2 = L14_2(L15_2)
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L3_2.caption = L10_2
    end
    L9_2 = L2_1.instance
    L9_2 = L9_2.video_ad
    L10_2 = L9_2
    L9_2 = L9_2.is_available
    L11_2 = L11_1
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L3_2.stateSelected = true
      A0_2._need_check_video_available = false
    else
      L3_2.stateSelected = false
      L9_2 = L7_2 < L8_2
      A0_2._need_check_video_available = L9_2
    end
    L9_2 = L4_1.setup_button_click
    L10_2 = L3_2
    
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.view_video
      L2_3 = L3_2
      L0_3(L1_3, L2_3)
      L0_3 = L5_2
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_video_cards
        L0_3(L1_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_def_video_views_count
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.get_video_views_count
  L7_2 = L7_2(L8_2)
  L8_2 = 100
  L9_2 = L8_2 / L6_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "progress"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "progress_label"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L7_2
  L13_2 = "/"
  L14_2 = L6_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2.caption = L12_2
  L10_2.progressRange = 100
  L12_2 = L7_2 * L9_2
  L10_2.progressPosition = L12_2
end

L10_1.fill_video = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_collection_cards_reset_cost
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L2_2 >= L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.buy_cards_pack
    L4_2(L5_2)
  else
    L4_2 = L7_1.need_more_gems
    L5_2 = {}
    L5_2.text_format = "actions.not_enought_resource_for_buy_collection_card_format"
    L5_2.cost = L3_2
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = L1_2.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gems
      L1_3 = L3_2
      if L0_3 >= L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.buy_cards_pack
        L1_3(L2_3)
      end
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
  end
end

L10_1.buy_cards_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "collection_cards"
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L5_2 = L4_2
    L4_2 = L4_2.get_current_league_level
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L6_2 = {}
    L6_2.mechanics = "shop"
    L6_2.type = "collection_item"
    L6_2.k2 = L5_2
    L7_2 = L3_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_vip_level
    L7_2 = L7_2(L8_2)
    L6_2.k3 = L7_2
    L7_2 = L9_1.stat_rewards
    L8_2 = L1_2.rewards
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = require
    L8_2 = "window.collection.card_opening_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = L1_2.rewards
    L10_2 = L2_2
    L11_2 = true
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  end
end

L10_1.buy_cards_pack = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L4_2 = L2_2
  L3_2 = L2_2.has_donate_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L5_1.collection_take_free_cards
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L4_2 = L2_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L2_1.instance
      L6_2 = L5_2.model
      L6_2 = L6_2.user
      L6_2 = L6_2.pvp_arena
      L7_2 = L6_2
      L6_2 = L6_2.get_current_league_level
      L9_2 = L5_2
      L8_2 = L5_2.server_time
      L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L8_2 = {}
      L8_2.mechanics = "free_cards_set"
      L8_2.type = "collection_item"
      L8_2.k2 = L7_2
      L9_2 = L5_2.model
      L9_2 = L9_2.user
      L10_2 = L9_2
      L9_2 = L9_2.get_vip_level
      L9_2 = L9_2(L10_2)
      L8_2.k3 = L9_2
      L9_2 = L9_1.stat_rewards
      L10_2 = L3_2.rewards
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L9_2 = require
      L10_2 = "window.collection.card_opening_modal"
      L9_2 = L9_2(L10_2)
      L10_2 = L9_2
      L11_2 = L3_2.rewards
      L12_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L10_2
      L11_2 = L10_2.show
      L11_2(L12_2)
    end
  end
end

L10_1.open_cards_pack = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.collection
  L3_2 = L1_2
  L2_2 = L1_2.video_cards_ready
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L5_1.collection_take_video_ad_cards
    L3_2 = {}
    L2_2 = L2_2(L3_2)
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute_drop
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L2_1.instance
      L5_2 = L4_2.model
      L5_2 = L5_2.user
      L5_2 = L5_2.pvp_arena
      L6_2 = L5_2
      L5_2 = L5_2.get_current_league_level
      L8_2 = L4_2
      L7_2 = L4_2.server_time
      L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
      L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = {}
      L7_2.mechanics = "video_adv"
      L7_2.type = "collection_item"
      L7_2.k2 = L6_2
      L8_2 = L4_2.model
      L8_2 = L8_2.user
      L9_2 = L8_2
      L8_2 = L8_2.get_vip_level
      L8_2 = L8_2(L9_2)
      L7_2.k3 = L8_2
      L8_2 = L9_1.stat_rewards
      L9_2 = L2_2.rewards
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = require
      L9_2 = "window.collection.card_opening_modal"
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L10_2 = L2_2.rewards
      L11_2 = L3_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.show
      L10_2(L11_2)
    end
  end
end

L10_1.open_video_cards = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L11_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = L11_1
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = L11_1
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L2_2.model
    L4_2 = L4_2.video_ad
    L5_2 = L11_1
    L4_2 = L4_2[L5_2]
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_used_count
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_2.def
    L7_2 = L7_2.count
    L8_2 = ""
    if L6_2 < L7_2 then
      L9_2 = TRSTR
      L8_2 = L9_2["video_offer.not_available"]
    else
      L10_2 = A0_2
      L9_2 = A0_2.get_video_time
      L9_2 = L9_2(L10_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["fortune.video.popup"]
      L13_2 = L6_1.timediff_tostring
      L14_2 = L9_2
      L13_2 = L13_2(L14_2)
      L11_2.time = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L8_2 = L10_2
    end
    L10_2 = A0_2
    L9_2 = A0_2.show_poppup
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L10_1.view_video = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show_modal = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = 365
  L4_2 = 508
  L5_2 = 95
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = A0_2.width
  L4_2 = L2_2[3]
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2[1]
  L3_2 = L3_2 / L4_2
  L4_2 = L9_1.get_cont_w_texture
  L5_2 = "gamedata/art/offer_packs/bg_girl.nxi"
  L6_2 = L2_2
  L7_2 = {}
  L8_2 = A0_2.left
  L8_2 = -L8_2
  L8_2 = L8_2 - 20
  L9_2 = A0_2.top
  L9_2 = L9_2 - 9
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = A0_2.width
  L10_2 = L2_2[3]
  L10_2 = L10_2 * L3_2
  L9_2 = L9_2 + L10_2
  L10_2 = A0_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = 396
  L7_2 = 372
  L8_2 = 95
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L2_2 = L5_2
  L5_2 = A0_2.width
  L6_2 = L2_2[3]
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2[1]
  L3_2 = L5_2 / L6_2
  L5_2 = L9_1.get_cont_w_texture
  L6_2 = "gamedata/art/offer_packs/bg_glow.nxi"
  L7_2 = L2_2
  L8_2 = {}
  L9_2 = A0_2.left
  L9_2 = -L9_2
  L9_2 = L9_2 - 30
  L10_2 = A0_2.top
  L10_2 = L10_2 - 45
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = A0_2.width
  L10_2 = 2 * L10_2
  L11_2 = L2_2[3]
  L11_2 = L11_2 * L3_2
  L10_2 = L10_2 + L11_2
  L11_2 = A0_2.height
  L11_2 = 1 * L11_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L4_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L7_2.scale = 0
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.pi
  L8_2 = L8_2 * 0.4
  L7_2.Angle = L8_2
  L8_2 = {}
  L9_2 = A0_2.width
  L9_2 = L9_2 - 20
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.Translate = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.GetColorModificator
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Color
  L10_2 = "#b8b9fa"
  L11_2 = 0.9
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.Color = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.AddObject
  L11_2 = L5_2
  L9_2(L10_2, L11_2)
  L9_2 = L4_1.create_delayed_container
  L10_2 = {}
  L11_2 = {}
  L12_2 = 55
  L13_2 = 95
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L10_2.scale = 0.5
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L10_2.ScaleX = -1
  L11_2 = {}
  L12_2 = A0_2.width
  L12_2 = L12_2 + 5
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.Translate = L11_2
  L12_2 = L9_2
  L11_2 = L9_2.AddObject
  L13_2 = L6_2
  L11_2(L12_2, L13_2)
  L12_2 = L9_2
  L11_2 = L9_2.AddObject
  L13_2 = L4_2
  L11_2(L12_2, L13_2)
  A0_2.object = L9_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 116
  L2_2 = 5
  L3_2 = {}
  L4_2 = "pass"
  L5_2 = "free_cards"
  L6_2 = "shop_cards"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L4_2 = L2_1.instance
  L4_2 = L4_2.video_ad
  L5_2 = L4_2
  L4_2 = L4_2.is_enabled
  L6_2 = L11_1
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "no_video_base"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L5_2.visible = false
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "no_video"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "video_ad"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
  else
    L2_2 = 121
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "video_ad"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = string
    L6_2 = L6_2.find
    L7_2 = A0_2.season
    L7_2 = L7_2.reskin
    if not L7_2 then
      L7_2 = ""
    end
    L8_2 = "common_base"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = A0_2.season
      L6_2 = L6_2.reskin
      if L6_2 == "common_base" then
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "no_video"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = false
      else
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "no_video"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = true
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "no_video"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = application
        L7_2 = L7_2.resources
        L8_2 = L7_2
        L7_2 = L7_2.GetDelayedImage
        L9_2 = "gamedata/art/collection/no_video_bg_"
        L10_2 = A0_2.season
        L10_2 = L10_2.card_reskin
        L11_2 = ".nxi"
        L9_2 = L9_2 .. L10_2 .. L11_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.image = L7_2
      end
      L5_2.visible = true
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "vip_girl"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L12_1
      L8_2 = L6_2
      L9_2 = A0_2.season
      L9_2 = L9_2.reskin
      L7_2(L8_2, L9_2)
    else
      L5_2.visible = false
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "no_video"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "no_video"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = application
      L7_2 = L7_2.resources
      L8_2 = L7_2
      L7_2 = L7_2.GetDelayedImage
      L9_2 = "gamedata/art/collection/no_video_bg_"
      L10_2 = A0_2.season
      L10_2 = L10_2.reskin
      L11_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.image = L7_2
    end
  end
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = {}
    L13_2 = L2_2
    L14_2 = L11_2.position
    L14_2 = L14_2.top
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.position = L12_2
    L2_2 = L2_2 + L1_2
  end
end

L10_1.align_widgets = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_free
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_check_video_available
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_video
    L2_2(L3_2)
  else
    L2_2 = A0_2.video_timer
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_video_timer
      L2_2(L3_2)
    end
  end
end

L10_1.update = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.video_ad_collection_reward
  if not L2_2 then
    L2_2 = A1_2.world_change
    if not L2_2 then
      L2_2 = A1_2.video_ad_event
      if not L2_2 then
        goto lbl_15
      end
      L2_2 = A1_2.video_ad_event
      if L2_2 ~= "video_did_close" then
        goto lbl_15
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_video
  L2_2(L3_2)
  ::lbl_15::
end

L10_1.process_events = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ad_view_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_video_time
  L2_2 = L2_2(L3_2)
  if L2_2 <= 0 then
    L4_2 = A0_2
    L3_2 = A0_2.fill_video
    L3_2(L4_2)
    return
  end
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = "#{icon_camera}"
  L6_2 = " "
  L7_2 = L6_1.timediff_tostring
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L1_2.caption = L3_2
end

L10_1.update_video_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.video_ad
  L4_2 = L11_1
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_used_count
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2.def
  L6_2 = L6_2.count
  if L5_2 >= L6_2 then
    L8_2 = L2_2
    L7_2 = L2_2.get_begin_of_local_day
    L9_2 = L3_2.day_reset_time
    L9_2 = L9_2()
    L10_2 = L3_2.used_at
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2 = L7_2 + 86400
    L1_2 = L7_2 - L4_2
    if L1_2 < 0 then
      L1_2 = 0
    end
  end
  return L1_2
end

L10_1.get_video_time = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_poppup = L13_1
return L10_1
