local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_scene_class"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.relic_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.iap"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.icon"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.notification_popup"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.commands"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L2_1
L17_1 = L17_1(L18_1)
L17_1.parent_visible = false
L17_1.name = "hero_pack_window"
L17_1.bonus_mechanic_name = "special_bonus"
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L17_1.hero_scene_class = L18_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/hero_packs_window.layout"
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "hero_packs"
  end
  A0_2.action_name = L2_2
  A0_2.cell_layout = "ui/actions/hero_packs_cell.layout"
  L3_2 = A0_2
  L2_2 = A0_2.has_bonus_block
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A0_2.cell_layout = "ui/actions/hero_packs_bulk_cell.layout"
  end
  A0_2.hero_cell_item_widget = "nx_item_79x69"
  L2_2 = {}
  A0_2.bulk_reward_icon_anims = L2_2
end

L17_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = TRSTR
  L2_2 = "action."
  L3_2 = A0_2.action_name
  L4_2 = ".title"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

L17_1.get_caption = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = A0_2.action
  L4_2 = L4_2.def
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.extra_data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_hero
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_benefit
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = A0_2.root
  L4_2 = A0_2
  L3_2 = A0_2.get_caption
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.send_open_stat
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.has_bonus_block
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_bonus_block
    L2_2(L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "bulk_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.eventMouseButtonClick
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_get_bulk_reward_click
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.align_panels
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.item_popup
  if not L2_2 then
    L2_2 = L15_1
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
    A0_2.item_popup = L2_2
  end
  L2_2 = A0_2.relic_popup
  if not L2_2 then
    L2_2 = L15_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup_relic.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = {}
    L4_2.resizable = true
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.relic_popup = L2_2
  end
end

L17_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "benefit"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "benefit"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L0_1.format
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["newbie_offer.benefit"]
    L6_2 = A0_2
    L5_2 = A0_2.get_benefit
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 * 100
    L3_2.count = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "x_label"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = "x"
    L4_2 = A0_2
    L3_2 = A0_2.get_benefit
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2.caption = L2_2
  end
end

L17_1.update_benefit = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.sale_def
  L3_2 = L3_2.item_id
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L17_1.get_hero_def = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = 1.4
  return L1_2
end

L17_1.get_hero_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_scene = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_def
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1
  L5_2 = L4_2
  L4_2 = L4_2.find_default_skin
  L6_2 = L3_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.hero_scene
  L6_2 = L5_2
  L5_2 = L5_2.set_hero_def
  L7_2 = L3_2
  L8_2 = L4_2 or L8_2
  if L4_2 then
    L8_2 = L4_2.id
  end
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.hero_scene
  L6_2 = L5_2
  L5_2 = L5_2.set_scale
  L8_2 = A0_2
  L7_2 = A0_2.get_hero_scale
  L7_2, L8_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.hero_scene
  L6_2 = L5_2
  L5_2 = L5_2.setup_hero
  L5_2(L6_2)
end

L17_1.load_hero = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L4_2 = A0_2.action_name
  L2_2.k2 = L4_2
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L4_2 = A0_2.hero_def
  if L4_2 then
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.id
  end
  L2_2.item = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.send_open_stat = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "scroll_w"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.redrawAllItems
    L1_2(L2_2)
  end
end

L17_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_popup
  if L1_2 then
    L1_2 = A0_2.relic_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = 1.4
  return L1_2
end

L17_1.get_hero_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = L2_2.sale_def
    if L3_2 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L3_2 = L2_2.sale_def
  L3_2 = L3_2.count_mult
  if 1 < L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "x_label_place"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "x_label"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = "x"
    L5_2 = L2_2.sale_def
    L5_2 = L5_2.count_mult
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
  end
  L3_2 = ipairs
  L4_2 = L2_2.sale_def
  L4_2 = L4_2.variants
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L5_1.donate
    L8_2 = L8_2.by_id
    L9_2 = L7_2.donate_id
    L8_2 = L8_2[L9_2]
    L9_2 = L5_1.items
    L9_2 = L9_2.by_id
    L10_2 = L2_2.sale_def
    L10_2 = L10_2.item_id
    L9_2 = L9_2[L10_2]
    if L8_2 and L9_2 then
      L11_2 = A0_2
      L10_2 = A0_2.fill_element
      L12_2 = L8_2
      L13_2 = L9_2
      L14_2 = L2_2
      L15_2 = L7_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.elements
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = log
      L11_2 = L11_2.info
      L12_2 = "add"
      L13_2 = L8_2.id
      L14_2 = L10_2.donate
      L14_2 = L14_2.localized_price
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A0_2.elements
  L4_2.elements_list = L5_2
  L4_2.window = A0_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.elements_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L4_2.getItemsCount = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.elements_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L4_2.getItemData = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.window
    L4_3 = L4_3.cell_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.eventMouseButtonClick
    
    function L6_3()
      local L0_4, L1_4, L2_4
      L0_4 = L4_2
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L4_3(L5_3, L6_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "price_btn"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L4_2.createWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.update_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L4_2.updateWidget = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L3_2
    L3_3 = L2_3
    L2_3 = L2_3.scrollToWidget
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L3_2
    L5_3 = L4_3
    L4_3 = L4_3.getIndexByWidget
    L6_3 = A1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.on_purchase_item
    L5_3 = L2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2.on_mouse_clicked = L5_2
  L3_2.delegate = L4_2
end

L17_1.fill_data = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L6_2.def = A1_2
  L7_2 = L13_1
  L8_2 = L7_2
  L7_2 = L7_2.get_localized_price
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.localized_price = L7_2
  L7_2 = A1_2.sale
  L6_2.is_hot = L7_2
  L7_2 = A1_2.icon
  L6_2.icon = L7_2
  L7_2 = TRSTR
  L8_2 = "purchase."
  L9_2 = A1_2.id
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L6_2.element_name = L7_2
  L7_2 = A1_2.gems
  L6_2.vip_points = L7_2
  L5_2.donate = L6_2
  L6_2 = A4_2.donate_count
  L5_2.purchase_count = L6_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L7_2 = A4_2.count
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = A3_2.sale_def
  L8_2 = L8_2.count_mult
  L7_2 = L7_2 * L8_2
  L6_2.amount = L7_2
  L7_2 = L6_1.reward_type
  L7_2 = L7_2.item
  L6_2.type = L7_2
  L5_2.item = L6_2
  return L5_2
end

L17_1.fill_element = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "price_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "element_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "element_name_tb"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "element_name_tb"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A2_2.donate
    L6_2 = L6_2.element_name
    L5_2.caption = L6_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "x_label"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "x_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = "x"
    L8_2 = A0_2
    L7_2 = A0_2.get_benefit
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.donate
  L6_2 = A2_2.donate
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.gems_all
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "gems_all_tb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L7_1.int_to_string
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gems
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "vip_points_tb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["vip_shop.base_gems_format"]
  L10_2 = A2_2.donate
  L10_2 = L10_2.def
  L10_2 = L10_2.vip_points
  if not L10_2 then
    L10_2 = A2_2.donate
    L10_2 = L10_2.def
    L10_2 = L10_2.gems
  end
  L8_2.points = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L4_2.selected = false
  L3_2.visible = true
  L6_2 = A2_2.donate
  L6_2 = L6_2.localized_price
  L3_2.caption = L6_2
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "set"
  L9_2 = L6_2
  L10_2 = A2_2.donate
  L10_2 = L10_2.localized_price
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2
    L8_2 = L8_2.createWidget
    L10_2 = "ItemWidget"
    L11_2 = A0_2.hero_cell_item_widget
    L12_2 = A2_2.item_container_coord
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L13_2 = L13_2()
    L14_2 = "item_container"
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L8_2
    L7_2.needMouse = false
    L7_2.inheritsPick = true
  else
    L8_2 = L7_2.coord
    A2_2.item_container_coord = L8_2
  end
  L8_2 = L9_1.fill_layout
  L9_2 = L7_2
  L10_2 = A2_2.item
  L8_2(L9_2, L10_2)
  L8_2 = L3_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L10_2 = L9_2
  L9_2 = L9_2.get
  L11_2 = A0_2.action_name
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "purchase_count"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2.active
  if not L11_2 then
    L3_2.visible = false
    L10_2.caption = ""
    return
  end
  L11_2 = A2_2.purchase_count
  L12_2 = L3_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.donate
  L13_2 = A2_2.donate
  L13_2 = L13_2.id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2
  L12_2 = L12_2.get_purchases_from
  L14_2 = L9_2.start_at
  L12_2 = L12_2(L13_2, L14_2)
  if L11_2 <= L12_2 then
    L3_2.visible = false
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "completed"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
    L13_2 = TRSTR
    L13_2 = L13_2["action.hero_packs.complete"]
    L10_2.caption = L13_2
  else
    L3_2.visible = true
    L14_2 = A1_2
    L13_2 = A1_2.findWidget
    L15_2 = "completed"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["action.hero_packs.purchase_count"]
    L16_2 = L11_2 - L12_2
    L14_2.available = L16_2
    L14_2.purchased = L12_2
    L14_2.total = L11_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L10_2.caption = L13_2
  end
end

L17_1.update_cell = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  L3_2 = not L3_2
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L13_1
    L10_2 = L9_2
    L9_2 = L9_2.get_localized_price
    L11_2 = L8_2.donate
    L11_2 = L11_2.def
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.donate
    L10_2 = L10_2.localized_price
    if L10_2 ~= L9_2 then
      L10_2 = L8_2.donate
      L10_2.localized_price = L9_2
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = "update price"
      L12_2 = L8_2.donate
      L12_2 = L12_2.localized_price
      L10_2(L11_2, L12_2)
      L3_2 = true
    end
  end
  if L3_2 then
    A0_2.action = L2_2
    L4_2 = L5_1
    L5_2 = L4_2
    L4_2 = L4_2.get_action_extra_data
    L6_2 = A0_2.action
    L6_2 = L6_2.def
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.extra_data = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "scroll_w"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.redrawAllItems
    L4_2(L5_2)
  end
  L4_2 = L2_2.active
  if not L4_2 then
    L4_2 = A0_2._lock_close
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.end_at
  if L5_2 then
    L5_2 = L2_2.end_at
    L5_2 = L5_2 - L1_2
    if L5_2 then
      goto lbl_77
    end
  end
  L5_2 = 0
  ::lbl_77::
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L8_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
end

L17_1.update = L19_1

function L19_1(A0_2)
  local L1_2
end

L17_1.update_progress = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_bonus_block
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_bonus_block
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L17_1.update_data = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L11_1.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L12_1.drop_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
end

L17_1.drop_rewards = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A0_2.action_name
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "action not active"
    L7_2 = A0_2.action_name
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.purchase_count
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.donate
  L7_2 = A1_2.donate
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.get_purchases_from
  L8_2 = L4_2.start_at
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 > L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.start_thread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      A0_2._lock_close = true
      L0_3 = L11_1.purchas_item_select
      L1_3 = A1_2.donate
      L1_3 = L1_3.def
      L2_3 = A0_2
      L3_3 = A2_2
      L4_3 = true
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
      if L0_3 then
        L0_3 = A0_2.root
        L1_3 = L0_3
        L0_3 = L0_3.findWidget
        L2_3 = "scroll_w"
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L1_3 = L0_3.scroll
          L3_3 = L0_3
          L2_3 = L0_3.updateData
          L2_3(L3_3)
          L0_3.scroll = L1_3
        end
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_data
      L0_3(L1_3)
      A0_2._lock_close = false
    end
    
    L7_2(L8_2, L9_2)
  end
end

L17_1.on_purchase_item = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
  end
end

L17_1.process_events = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.is_reward_will_usable
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L17_1.is_item_usable = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.sale_def
  if L3_2 then
    L3_2 = L2_2.sale_def
    L3_2 = L3_2.bulks
    L3_2 = #L3_2
    L3_2 = 0 < L3_2
  end
  return L3_2
end

L17_1.has_bonus_block = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_action_model
  L3_2 = L3_2(L4_2)
  L4_2 = assert
  L5_2 = L2_2.sale_def
  L5_2 = L5_2.bulks
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = #L4_2
  L5_2.total_buys = L6_2
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A0_2.elements
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.donate
    L13_2 = L11_2.donate
    L13_2 = L13_2.id
    L12_2 = L12_2[L13_2]
    L13_2 = L12_2
    L12_2 = L12_2.get_purchases_from
    L14_2 = L2_2.start_at
    L12_2 = L12_2(L13_2, L14_2)
    L6_2 = L6_2 + L12_2
  end
  L5_2.current_buys = L6_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L4_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    if 0 < L13_2 then
      L14_2 = {}
      L16_2 = L3_2
      L15_2 = L3_2.get_bulk_reward
      L17_2 = L5_1
      L18_2 = L17_2
      L17_2 = L17_2.get_hero_with_stone
      L19_2 = L2_2.sale_def
      L19_2 = L19_2.item_id
      L17_2 = L17_2(L18_2, L19_2)
      L17_2 = L17_2.id
      L18_2 = L13_2
      L19_2 = L2_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L14_2.items = L15_2
      L14_2.buy_count = L12_2
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L7_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L15_2 = "count"
      L16_2 = #L7_2
      L15_2 = L15_2 .. L16_2
      L8_2[L15_2] = L12_2
    end
  end
  L5_2.text_args = L8_2
  L5_2.reward_buys = L7_2
  L10_2 = L3_2
  L9_2 = L3_2.get_bulk_from_time
  L11_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.start_at
  if L9_2 >= L10_2 then
    L9_2 = L3_2.last_bulk_reward_taken
    if L9_2 then
      goto lbl_87
    end
  end
  L9_2 = 0
  ::lbl_87::
  L5_2.taken_count = L9_2
  L10_2 = L3_2
  L9_2 = L3_2.is_bulk_reward_available
  L11_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.reward_enabled = L9_2
  L5_2.progress_len = 265
  return L5_2
end

L17_1.get_bonus_block_data = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bulk_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  if A1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = {}
    L4_2 = 160
    L5_2 = 100
    L6_2 = 447
    L7_2 = 265
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L3_2[3] = L6_2
    L3_2[4] = L7_2
    L2_2.position = L3_2
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = {}
    L4_2 = 160
    L5_2 = 38
    L6_2 = 447
    L7_2 = 327
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L3_2[3] = L6_2
    L3_2[4] = L7_2
    L2_2.position = L3_2
  end
end

L17_1.align_panels = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.format
  L3_2 = TRSTR
  L3_2 = L3_2["hero_packs.bonus_reward_desc"]
  L4_2 = A1_2.text_args
  return L2_2(L3_2, L4_2)
end

L17_1.format_bonus_rewards_desc = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_block_data
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.align_panels
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "progress_lbl"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.format_bonus_rewards_desc
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.caption = L4_2
  L4_2 = L2_2.reward_enabled
  A0_2.bulk_reward_enabled = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "taken_1"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or A1_2 then
    L6_2 = L2_2.progress_len
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L2_2.total_buys
    L8_2 = L6_2 / L8_2
    L7_2 = L7_2(L8_2)
    L8_2 = L2_2.total_buys
    L6_2 = L7_2 * L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L6_2
    L10_2 = 14
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.size = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.destroyAllChilds
    L8_2(L9_2)
    L8_2 = 1
    L9_2 = L2_2.total_buys
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L4_2
      L12_2 = L4_2.createWidget
      L14_2 = "Widget"
      L15_2 = "nx_common_progress_tile"
      L16_2 = MyGUI
      L16_2 = L16_2.IntCoord
      L17_2 = L11_2 - 1
      L17_2 = L7_2 * L17_2
      L18_2 = 0
      L19_2 = L7_2 + 1
      L20_2 = 14
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = MyGUI
      L17_2 = L17_2.Align
      L17_2 = L17_2()
      L18_2 = "taken_"
      L19_2 = L11_2
      L18_2 = L18_2 .. L19_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L12_2.needMouse = false
      L12_2.inheritsPick = true
      L12_2.enabled = false
    end
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "bulk_reward_panel"
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.destroyAllChilds
    L9_2(L10_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "bulk_notification"
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "bulk_notification"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
    end
    L9_2 = {}
    A0_2.bulk_reward_widgets = L9_2
    L9_2 = ipairs
    L10_2 = L2_2.reward_buys
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.buy_count
      L15_2 = L2_2.current_buys
      L14_2 = L14_2 <= L15_2
      L15_2 = L2_2.taken_count
      L16_2 = L13_2.buy_count
      L15_2 = L15_2 >= L16_2
      L16_2 = A0_2.bulk_reward_widgets
      L17_2 = L13_2.buy_count
      L19_2 = A0_2
      L18_2 = A0_2.fill_bonus_block_reward
      L20_2 = L8_2
      L21_2 = L13_2
      L22_2 = MyGUI
      L22_2 = L22_2.IntPoint
      L23_2 = math
      L23_2 = L23_2.floor
      L24_2 = L13_2.buy_count
      L24_2 = L6_2 * L24_2
      L25_2 = L2_2.total_buys
      L24_2 = L24_2 / L25_2
      L23_2 = L23_2(L24_2)
      L23_2 = L23_2 - 25
      L24_2 = 0
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L15_2
      L24_2 = L14_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L16_2[L17_2] = L18_2
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "bulk_notification"
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L16_2 = A0_2.root
        L17_2 = L16_2
        L16_2 = L16_2.findWidget
        L18_2 = "bulk_notification"
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = A0_2.root
        L18_2 = L17_2
        L17_2 = L17_2.findWidget
        L19_2 = "bulk_notification"
        L17_2 = L17_2(L18_2, L19_2)
        L17_2 = L17_2.visible
        L17_2 = L14_2 or L17_2
        if not L17_2 and L14_2 then
          L17_2 = not L15_2
        end
        L16_2.visible = L17_2
      end
    end
  end
  L6_2 = 1
  L7_2 = L2_2.current_buys
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L4_2
    L10_2 = L4_2.findWidget
    L12_2 = "taken_"
    L13_2 = L9_2
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.enabled = true
  end
end

L17_1.setup_bonus_block = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = nil
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.relic
  if A3_2 == L5_2 then
    L5_2 = L4_1.get_relic_action_descr
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
    L5_2 = A0_2.relic_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = L4_1.get_item_full_descr
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
    L5_2 = A0_2.item_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L17_1.show_item_popup = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L6_2 = A2_2.items
  L6_2 = #L6_2
  L7_2 = 11
  L8_2 = 19
  L9_2 = 3
  L10_2 = 3
  L11_2 = 0
  L12_2 = MyGUI
  L12_2 = L12_2.LayoutManager
  L12_2 = L12_2.getInstancePtr
  L12_2 = L12_2()
  L13_2 = L12_2
  L12_2 = L12_2.loadLayout
  L14_2 = "ui/actions/hero_packs_bonus_cell.layout"
  L15_2 = ""
  L16_2 = A1_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L12_2 = L12_2[1]
  L12_2.position = A3_2
  L13_2 = A5_2 or L13_2
  if A5_2 then
    L13_2 = not A4_2
  end
  if L6_2 <= 2 then
    L15_2 = L12_2
    L14_2 = L12_2.findWidget
    L16_2 = "items_container"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = {}
    L16_2 = 0
    L17_2 = L7_2 / L6_2
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L14_2.position = L15_2
  end
  L14_2 = 0
  L15_2 = 0
  L16_2 = ipairs
  L17_2 = A2_2.items
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = nil
    L22_2 = L20_2.type
    L23_2 = L6_1.reward_type
    L23_2 = L23_2.item
    if L22_2 == L23_2 then
      L23_2 = L12_2
      L22_2 = L12_2.findWidget
      L24_2 = "items_container"
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L22_2
      L22_2 = L22_2.createWidget
      L24_2 = "ItemWidget"
      L25_2 = "nx_item_29x27_text"
      L26_2 = MyGUI
      L26_2 = L26_2.IntCoord
      L27_2 = L11_2 % 2
      L27_2 = L8_2 * L27_2
      L28_2 = L7_2 * L11_2
      L29_2 = 29
      L30_2 = 27
      L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
      L27_2 = MyGUI
      L27_2 = L27_2.Align
      L27_2 = L27_2()
      L28_2 = ""
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      L21_2 = L22_2
      L23_2 = A0_2
      L22_2 = A0_2.is_item_usable
      L24_2 = L20_2
      L22_2 = L22_2(L23_2, L24_2)
      if A4_2 then
        L22_2 = false
      end
      L23_2 = L9_1.fill_layout
      L24_2 = L21_2
      L25_2 = {}
      L26_2 = L20_2.id
      L25_2.id = L26_2
      L26_2 = L20_2.type
      L25_2.type = L26_2
      L26_2 = L20_2.amount
      L25_2.amount = L26_2
      L25_2.notification = L22_2
      L25_2.always_show_amount = true
      L26_2 = A4_2
      L23_2(L24_2, L25_2, L26_2)
      L14_2 = L14_2 + 29
      L15_2 = L15_2 + 27
    else
      L22_2 = L20_2.type
      L23_2 = L6_1.reward_type
      L23_2 = L23_2.relic
      if L22_2 == L23_2 then
        L23_2 = L12_2
        L22_2 = L12_2.findWidget
        L24_2 = "items_container"
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = L22_2
        L22_2 = L22_2.createWidget
        L24_2 = "ItemWidget"
        L25_2 = "nx_relic_40"
        L26_2 = MyGUI
        L26_2 = L26_2.IntCoord
        L27_2 = L11_2 % 2
        L27_2 = L27_2 + 1
        L27_2 = L10_2 * L27_2
        L28_2 = L11_2 + 1
        L28_2 = L9_2 * L28_2
        L29_2 = 40
        L30_2 = 40
        L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
        L27_2 = MyGUI
        L27_2 = L27_2.Align
        L27_2 = L27_2()
        L28_2 = ""
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
        L21_2 = L22_2
        L22_2 = L10_1.fill_layout
        L23_2 = L21_2
        L24_2 = {}
        L25_2 = L20_2.id
        L24_2.id = L25_2
        L25_2 = A4_2
        L22_2(L23_2, L24_2, L25_2)
        L23_2 = L12_2
        L22_2 = L12_2.findWidget
        L24_2 = "items_container"
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = {}
        L24_2 = 0
        L25_2 = 0
        L23_2[1] = L24_2
        L23_2[2] = L25_2
        L22_2.position = L23_2
        L14_2 = L14_2 + 42
        L15_2 = L15_2 + 42
      else
        return
      end
    end
    L22_2 = A0_2.bulk_reward_enabled
    L22_2 = not L22_2
    L21_2.needMouse = L22_2
    L22_2 = A0_2.bulk_reward_enabled
    L21_2.inheritsPick = L22_2
    L22_2 = A0_2.bulk_reward_enabled
    if not L22_2 and not A4_2 then
      L23_2 = L21_2
      L22_2 = L21_2.eventMouseButtonClick
      
      function L24_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_item_popup
        L3_3 = A0_3
        L4_3 = L20_2.id
        L5_3 = L20_2.type
        L1_3(L2_3, L3_3, L4_3, L5_3)
      end
      
      L22_2(L23_2, L24_2)
    end
    L11_2 = L11_2 + 1
  end
  L16_2 = {}
  L17_2 = L14_2 / 2
  L18_2 = L14_2 / 2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  if L13_2 then
    L17_2 = L14_1.pulse_widget
    L19_2 = L12_2
    L18_2 = L12_2.findWidget
    L20_2 = "items_container"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = nil
    L20_2 = 1.1
    L21_2 = 2
    L22_2 = L16_2
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
  else
    L17_2 = A0_2.bulk_reward_icon_anims
    L17_2 = L17_2[A2_2]
    if L17_2 then
      L17_2 = A0_2.bulk_reward_icon_anims
      L17_2 = L17_2[A2_2]
      L18_2 = L17_2
      L17_2 = L17_2.Stop
      L17_2(L18_2)
      L17_2 = A0_2.bulk_reward_icon_anims
      L17_2[A2_2] = nil
    end
  end
  L18_2 = L12_2
  L17_2 = L12_2.findWidget
  L19_2 = "already_got"
  L17_2 = L17_2(L18_2, L19_2)
  L17_2.visible = A4_2
  L18_2 = L12_2
  L17_2 = L12_2.setUserString
  L19_2 = "drop_to"
  L20_2 = "items"
  L17_2(L18_2, L19_2, L20_2)
  return L12_2
end

L17_1.fill_bonus_block_reward = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.bulk_reward_enabled
  if not L1_2 then
    return
  end
  A0_2.bulk_reward_enabled = false
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_action_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.is_bulk_reward_available
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_next_reward_index
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L16_1.action_get_bulk_reward
  L5_2 = {}
  L6_2 = A0_2.action_name
  L5_2.action_name = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = A0_2.bonus_mechanic_name
  L6_2.mechanics = L7_2
  L6_2.k1 = L3_2
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_vip_level
  L7_2 = L7_2(L8_2)
  L6_2.k3 = L7_2
  L7_2 = L4_1.stat_rewards
  L8_2 = L4_2.rewards
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.free
  L7_2(L8_2)
  L7_2 = A0_2.bulk_reward_widgets
  L7_2 = L7_2[L3_2]
  if L7_2 then
    L8_2 = A0_2.bulk_reward_icon_anims
    L8_2 = L8_2[L3_2]
    if L8_2 then
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2 = L8_2[L3_2]
      L9_2 = L8_2
      L8_2 = L8_2.Stop
      L8_2(L9_2)
      L8_2 = A0_2.bulk_reward_icon_anims
      L8_2[L3_2] = nil
    end
    L8_2 = L12_1.drop_widget
    L9_2 = L7_2
    L10_2 = A0_2
    L8_2(L9_2, L10_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_data
  L10_2 = true
  L8_2(L9_2, L10_2)
end

L17_1.on_get_bulk_reward_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L17_1.get_action_model = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L5_1.action_settings
  L1_2 = L1_2.action_hero_pack_x_value
  return L1_2
end

L17_1.get_benefit = L19_1
return L17_1
