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
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "ui.tab_page_base"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L10_1.name = "shop"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/actions/fortune/shop_tab.layout"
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
  L2_2 = A0_2
  L1_2 = A0_2.check_window_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.set_unic_rewards_panel_visible
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L10_1.check_window_gui = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L10_1.get_need_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_gems_pack
  L1_2(L2_2)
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
  L1_2 = A0_2.update_gems_pack
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_packs
  L1_2(L2_2)
end

L10_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gems_pack"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/actions/fortune/pack_item.layout"
  L5_2 = ""
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2._gems_layout = L2_2
  L3_2 = L2_1.fortune_settings
  L3_2 = L3_2.gems_pack_reward
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "item_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["fortune.gems_pack_name"]
  L4_2.caption = L5_2
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "benefit_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "pack_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/fortune_gems_pack_icon.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "pack_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.height
  L6_2 = L6_2 - 20
  L6_2 = L6_2 * 0.5
  L7_2 = L5_2.width
  L7_2 = L7_2 / 1
  L9_2 = L5_2
  L8_2 = L5_2.destroyAllChilds
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.createWidget
  L10_2 = "TextWidget"
  L11_2 = "nx_label_h2_autosize"
  L12_2 = MyGUI
  L12_2 = L12_2.IntCoord
  L13_2 = 0
  L14_2 = L6_2
  L15_2 = L7_2
  L16_2 = 20
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L13_2 = MyGUI
  L13_2 = L13_2.Align
  L13_2 = L13_2()
  L14_2 = ""
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L6_1.int_to_string
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L10_2 = TRSTR
  L10_2 = L10_2.icon_fortune_coins
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L8_2.inheritsPick = false
  L8_2.needMouse = true
  L10_2 = L8_2
  L9_2 = L8_2.setUserString
  L11_2 = "create_fireworks"
  L12_2 = "fortune_coins"
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.setUserString
  L11_2 = "item_amount"
  L12_2 = L3_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.setUserString
  L11_2 = "dnt_destroy"
  L12_2 = "true"
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L3_1.center_widgets_in_container_h
  L10_2 = L5_2
  L11_2 = {}
  L12_2 = L8_2
  L11_2[1] = L12_2
  L12_2 = nil
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L3_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = A0_3
    L4_3 = TRSTR
    L4_3 = L4_3.fortune_coins
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L3_1.setup_button_click
  L10_2 = L4_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.buy_gems_pack
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L3_1.setup_button_click
  L10_2 = L2_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3
    L1_3 = A0_3.findWidget
    L3_3 = "pack_icon"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = L1_3
    L5_3 = TRSTR
    L5_3 = L5_3["fortune.gems_pack_name"]
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.update_gems_pack
  L9_2(L10_2)
end

L10_1.fill_gems_pack = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._gems_layout
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "pack_btn"
    L2_2 = L2_2(L3_2, L4_2)
  end
  if L2_2 then
    L3_2 = L1_1.instance
    L4_2 = L2_1.fortune_settings
    L4_2 = L4_2.gems_pack_price
    L5_2 = L3_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2 = L6_2(L7_2)
    L7_2 = L3_2.model
    L7_2 = L7_2.fortune
    L8_2 = L7_2
    L7_2 = L7_2.get_gems_buy_count
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_1.fortune_settings
    L8_2 = L8_2.gems_pack_max
    L9_2 = L4_2 <= L5_2 and L7_2 < L8_2
    L2_2.stateSelected = L9_2
    if L4_2 > L5_2 then
      L9_2 = L7_1.colors
      L9_2 = L9_2.insufficient
      if L9_2 then
        goto lbl_39
      end
    end
    L9_2 = ""
    ::lbl_39::
    L10_2 = L9_2
    L11_2 = L6_1.int_to_string
    L12_2 = L4_2
    L11_2 = L11_2(L12_2)
    L12_2 = "#ffffff"
    L13_2 = TRSTR
    L13_2 = L13_2.icon_gems
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L2_2.caption = L10_2
  end
end

L10_1.update_gems_pack = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L1_1.instance
  L3_2 = L2_1.fortune_settings
  L3_2 = L3_2.gems_pack_price
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L5_2 = L8_1.need_more_gems
    L6_2 = {}
    L6_2.cost = L3_2
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_gems_pack
      L0_3(L1_3)
    end
    
    L6_2.wait_callback = L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.fortune
  L7_2 = L6_2
  L6_2 = L6_2.get_gems_buy_count
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.fortune_settings
  L7_2 = L7_2.gems_pack_max
  if L6_2 >= L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["pair_chest.bought"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L9_1.buy_fortune_gems_pack
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L2_2
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = {}
      L2_3.mechanics = "shop"
      L2_3.k1 = "fortune"
      L3_3 = L7_1.stat_rewards
      L4_3 = L0_3.rewards
      L5_3 = L2_3
      L3_3(L4_3, L5_3)
      L3_3 = L0_3.spent_currency
      if L3_3 then
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.send_event
        L5_3 = "spent"
        L6_3 = {}
        L6_3.mechanics = "shop"
        L6_3.k1 = "fortune"
        L6_3.type = "gems"
        L7_3 = L0_3.spent_currency
        L6_3.count = L7_3
        L7_3 = L2_2.model
        L7_3 = L7_3.user
        L7_3 = L7_3.resources
        L7_3 = L7_3.gems
        L6_3.value = L7_3
        L3_3(L4_3, L5_3, L6_3)
      end
      L3_3 = A0_2._gems_layout
      if L3_3 then
        L3_3 = A0_2._gems_layout
        L4_3 = L3_3
        L3_3 = L3_3.findWidget
        L5_3 = "rewards_container"
        L3_3 = L3_3(L4_3, L5_3)
      end
      if L3_3 then
        L4_3 = L3_1.drop_rewards
        L5_3 = L3_3
        L6_3 = L1_3
        L4_3(L5_3, L6_3)
      end
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_gems_pack
    L2_3(L3_3)
  end
  
  L8_2(L9_2, L10_2)
end

L10_1.buy_gems_pack = L11_1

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
  L2_2 = L2_1.fortune_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L4_1.donate_type
    L8_2 = L8_2.fortune_offer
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
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.donate
  L6_2 = A3_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.gems_all
  L5_2 = L5_2(L6_2)
  if L5_2 and 0 < L5_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L4_2
    L8_2 = {}
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.gems
    L8_2.type = L9_2
    L8_2.amount = L5_2
    L6_2(L7_2, L8_2)
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L6_2
    L13_2 = L6_2.createWidget
    L15_2 = "TextWidget"
    L16_2 = "nx_label_h2_autosize"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = 7
    L19_2 = 5
    L20_2 = 43
    L21_2 = 20
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = "ticket_icons"
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = L4_1.reward_type
    L14_2 = L14_2._tostring
    L15_2 = L12_2.type
    L14_2 = L14_2[L15_2]
    L15_2 = L6_1.int_to_string
    L16_2 = L12_2.amount
    L15_2 = L15_2(L16_2)
    L16_2 = TRSTR
    L17_2 = "icon_"
    L18_2 = L14_2
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L15_2 = L15_2 .. L16_2
    L13_2.caption = L15_2
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L7_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L13_2.textAlign = "Right VCenter"
    L13_2.inheritsPick = false
    L13_2.needMouse = true
    L16_2 = L13_2
    L15_2 = L13_2.setUserString
    L17_2 = "create_fireworks"
    L18_2 = L14_2
    L15_2(L16_2, L17_2, L18_2)
    L16_2 = L13_2
    L15_2 = L13_2.setUserString
    L17_2 = "item_amount"
    L18_2 = L12_2.amount
    L15_2(L16_2, L17_2, L18_2)
    L16_2 = L13_2
    L15_2 = L13_2.setUserString
    L17_2 = "dnt_destroy"
    L18_2 = "true"
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = L3_1.setup_button_click
    L16_2 = L13_2
    
    function L17_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L5_3 = L14_2
      L4_3 = L4_3[L5_3]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L15_2(L16_2, L17_2)
  end
end

L10_1.create_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
      L7_2 = L5_2
      L6_2 = L5_2.destroyAllChilds
      L6_2(L7_2)
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/actions/fortune/pack_item.layout"
      L9_2 = ""
      L10_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L7_2 = A0_2._packs
      L7_2 = L7_2[L4_2]
      L8_2 = L2_1.donate
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L10_2 = A0_2
      L9_2 = A0_2.create_rewards
      L11_2 = L6_2
      L12_2 = L7_2.rewards
      L13_2 = L8_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L5_1
      L10_2 = L9_2
      L9_2 = L9_2.get_localized_price
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L6_2
      L10_2 = L6_2.findWidget
      L12_2 = "pack_btn"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.caption = L9_2
      L11_2 = L3_1.setup_button_click
      L12_2 = L10_2
      
      function L13_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.buy_pack
          L3_3 = L7_2
          L4_3 = L6_2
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
      
      L11_2(L12_2, L13_2)
      L12_2 = L6_2
      L11_2 = L6_2.eventMouseButtonPressed
      
      function L13_2(A0_3)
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
      
      L11_2(L12_2, L13_2)
      L12_2 = L6_2
      L11_2 = L6_2.findWidget
      L13_2 = "vip_text"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["vip_shop.base_gems_format_short"]
      L15_2 = L6_1.int_to_string
      L16_2 = L8_2.vip_points
      L15_2 = L15_2(L16_2)
      L13_2.points = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
      L13_2 = L6_2
      L12_2 = L6_2.findWidget
      L14_2 = "pack_icon"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = application
      L13_2 = L13_2.resources
      L14_2 = L13_2
      L13_2 = L13_2.GetDelayedImage
      L15_2 = "gamedata/art/actions/fortune_pack_icon_"
      L16_2 = L8_2.id
      L17_2 = ".nxi"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.image = L13_2
      L12_2 = L1_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.fortune_offers
      L13_2 = L7_2.id
      L12_2 = L12_2[L13_2]
      L14_2 = L12_2
      L13_2 = L12_2.get_available_count
      L13_2 = L13_2(L14_2)
      L14_2 = 0 < L13_2
      L10_2.stateSelected = L14_2
      L14_2 = A0_2._packs_wigets
      L15_2 = L7_2.id
      L14_2[L15_2] = L6_2
      L15_2 = L6_2
      L14_2 = L6_2.findWidget
      L16_2 = "item_name"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = TRSTR
      L16_2 = "fortune.pack_name."
      L17_2 = L7_2.id
      L16_2 = L16_2 .. L17_2
      L15_2 = L15_2[L16_2]
      L14_2.caption = L15_2
      L16_2 = L6_2
      L15_2 = L6_2.findWidget
      L17_2 = "benefit_panel"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L8_2.sale
      if not L16_2 then
        L16_2 = 0
      end
      L16_2 = 1 < L16_2
      L15_2.visible = L16_2
      L17_2 = L15_2
      L16_2 = L15_2.findWidget
      L18_2 = "x_label"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = "x"
      L18_2 = L8_2.sale
      if not L18_2 then
        L18_2 = 0
      end
      L17_2 = L17_2 .. L18_2
      L16_2.caption = L17_2
    end
  end
end

L10_1.load_packs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = 1
  L2_2 = L2_1.fortune_packs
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
      L9_2 = L5_1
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
      L11_2 = L11_2.fortune_offers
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
      L14_2 = TRSTR
      L15_2 = "fortune.pack_name."
      L16_2 = L6_2.id
      L15_2 = L15_2 .. L16_2
      L14_2 = L14_2[L15_2]
      L13_2.caption = L14_2
      L15_2 = L7_2
      L14_2 = L7_2.findWidget
      L16_2 = "benefit_panel"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L8_2.sale
      if not L15_2 then
        L15_2 = 0
      end
      L15_2 = 1 < L15_2
      L14_2.visible = L15_2
      L16_2 = L14_2
      L15_2 = L14_2.findWidget
      L17_2 = "x_label"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = "x"
      L17_2 = L8_2.sale
      if not L17_2 then
        L17_2 = 0
      end
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
    end
  end
end

L10_1.update_packs = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.fortune_offers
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
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_dots
        L1_3(L2_3)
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
  L4_2 = L4_2.fortune_offers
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
  local L1_2, L2_2
  L1_2 = A0_2.window
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.update_dots
    if L1_2 then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.update_dots
      L1_2(L2_2)
    end
  end
end

L10_1.update_dots = L11_1
return L10_1
