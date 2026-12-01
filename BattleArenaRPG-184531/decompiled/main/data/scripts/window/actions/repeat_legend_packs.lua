local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.actions.hero_scene_class"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.iap"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.time"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.rewards_fill"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.commands"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.rune_cell"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L17_1.parent_visible = false
L17_1.name = "repeat_legend_packs"
L18_1 = L0_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L17_1.hero_scene_class = L18_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L18_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.scene_layout = "ui/actions/repeat_legend_action_hero_scene.layout"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2
end

L18_1.fill_skills = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_take_btn_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.on_take_btn = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_take_btn
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L2_2 = L7_1.setup_button_click
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "take_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_legend_item_container_MouseButtonClick
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2 = L7_1.setup_button_click
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "info_item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L18_1.setup_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.load_hero
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.object
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.ScaleX
  L4_2 = -L4_2
  L3_2.ScaleX = L4_2
end

L18_1.load_hero = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/repeat_legend_packs_window.layout"
  L1_2 = {}
  A0_2.elements = L1_2
  A0_2.action_name = "repeat_legend_packs"
  A0_2.cell_layout = "ui/actions/repeat_legend_packs_cell.layout"
end

L17_1._init = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["action.repeat_legend_packs.name"]
  return L1_2
end

L17_1.get_caption = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.repeat_legend_packs
  return L1_2
end

L17_1.get_model = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_progress_panel
  L1_2(L2_2)
  L1_2 = A0_2.root
  L3_2 = A0_2
  L2_2 = A0_2.get_caption
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
  L1_2 = A0_2.item_popup
  if not L1_2 then
    L1_2 = L12_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
  end
end

L17_1.on_show = L19_1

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
  L3_2 = L2_2.def
  L3_2 = L3_2.soul_stone_id
  L4_2 = L6_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L17_1.get_hero_def = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = 0.75
  return L1_2
end

L17_1.get_hero_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.hero_scene_class
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_def
  L3_2 = L3_2(L4_2)
  A0_2.hero_def = L3_2
  A0_2.hero_scene = L2_2
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_hero_def
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_def
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.set_scale
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_scale
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.setup_hero
  L3_2(L4_2)
  L3_2 = A0_2.hero_scene
  L4_2 = L3_2
  L3_2 = L3_2.setup_click
  L3_2(L4_2)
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
    L2_2 = A0_2
    L1_2 = A0_2.fill_progress_panel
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_packs_info
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.soul_stone_rew
  A0_2._soul_stone_reward = L5_2
  L5_2 = ipairs
  L6_2 = L4_2.packs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.donate
    if L10_2 then
      L12_2 = A0_2
      L11_2 = A0_2.fill_element
      L13_2 = L10_2
      L14_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.elements
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "scroll_w"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A0_2.elements
  L6_2.elements_list = L7_2
  L6_2.window = A0_2
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.elements
    L1_3 = #L1_3
    return L1_3
  end
  
  L6_2.getItemsCount = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.elements
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L6_2.getItemData = L7_2
  
  function L7_2(A0_3, A1_3)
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
      L0_4 = L6_2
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
  
  L6_2.createWidget = L7_2
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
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
  
  L6_2.updateWidget = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L5_2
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
  
  L6_2.on_mouse_clicked = L7_2
  L5_2.delegate = L6_2
end

L17_1.fill_data = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L4_2.def = A1_2
  L5_2 = L9_1
  L6_2 = L5_2
  L5_2 = L5_2.get_localized_price
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.localized_price = L5_2
  L5_2 = A1_2.sale
  L4_2.is_hot = L5_2
  L5_2 = A1_2.vip_points
  if not L5_2 then
    L5_2 = A1_2.gems
  end
  L4_2.vip_points = L5_2
  L3_2.donate = L4_2
  L4_2 = A2_2.rewards
  L3_2.rewards = L4_2
  return L3_2
end

L17_1.fill_element = L19_1
L19_1 = {}
L20_1 = {}
L20_1.xpos = 22
L20_1.ypos = 74
L21_1 = {}
L21_1.xpos = 81
L21_1.ypos = 74
L22_1 = {}
L22_1.xpos = 53
L22_1.ypos = 37
L23_1 = {}
L23_1.xpos = 52
L23_1.ypos = 112
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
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
  L7_2 = "items_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L19_1[L9_2]
    L11_2 = L11_2.xpos
    L12_2 = L19_1[L9_2]
    L12_2 = L12_2.ypos
    L13_2 = nil
    L14_2 = L10_2.type
    L15_2 = L10_1.extra_reward_type
    L15_2 = L15_2.rune_rnd
    if L14_2 == L15_2 then
      L15_2 = L5_2
      L14_2 = L5_2.createWidget
      L16_2 = "Widget"
      L17_2 = "nx_rune_51"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = L11_2 - 23
      L20_2 = L12_2 - 23
      L21_2 = 46
      L22_2 = 46
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2()
      L20_2 = ""
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L13_2 = L14_2
      L14_2 = L16_1.fill_rnd_rune
      L15_2 = L13_2
      L16_2 = L10_2
      L14_2(L15_2, L16_2)
      L15_2 = L13_2
      L14_2 = L13_2.createWidget
      L16_2 = "Widget"
      L17_2 = "nx_rune_glare"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 2
      L20_2 = 0
      L21_2 = 26
      L22_2 = 30
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2()
      L20_2 = "glare"
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L14_2.inheritsPick = true
    else
      L14_2 = L10_2.type
      L15_2 = L10_1.extra_reward_type
      L15_2 = L15_2.item
      if L14_2 == L15_2 then
        L15_2 = L5_2
        L14_2 = L5_2.createWidget
        L16_2 = "ItemWidget"
        L17_2 = "nx_item_38x33_text"
        L18_2 = MyGUI
        L18_2 = L18_2.IntCoord
        L19_2 = L11_2 - 18
        L20_2 = L12_2 - 16
        L21_2 = 38
        L22_2 = 33
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L19_2 = MyGUI
        L19_2 = L19_2.Align
        L19_2 = L19_2()
        L20_2 = "item_container_"
        L21_2 = L9_2
        L20_2 = L20_2 .. L21_2
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L13_2 = L14_2
        L14_2 = L5_1.fill_layout
        L15_2 = L13_2
        L16_2 = L10_2
        L17_2 = false
        L14_2(L15_2, L16_2, L17_2)
      else
        L15_2 = L5_2
        L14_2 = L5_2.createWidget
        L16_2 = "ItemWidget"
        L17_2 = "nx_item_38x33_text"
        L18_2 = MyGUI
        L18_2 = L18_2.IntCoord
        L19_2 = L11_2 - 18
        L20_2 = L12_2 - 16
        L21_2 = 38
        L22_2 = 33
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L19_2 = MyGUI
        L19_2 = L19_2.Align
        L19_2 = L19_2()
        L20_2 = "item_container_"
        L21_2 = L9_2
        L20_2 = L20_2 .. L21_2
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L13_2 = L14_2
        L14_2 = L5_1.resource_cell
        L15_2 = L13_2
        L16_2 = {}
        L17_2 = L10_2.amount
        L16_2.amount = L17_2
        L17_2 = L10_1.reward_type
        L17_2 = L17_2._tostring
        L18_2 = L10_2.type
        L17_2 = L17_2[L18_2]
        L16_2.resource_name = L17_2
        L14_2(L15_2, L16_2)
      end
    end
    L13_2.inheritsPick = false
    L14_2 = L14_1.get_reward_icon
    L15_2 = L10_2.type
    L14_2 = L14_2(L15_2)
    if L14_2 then
      L16_2 = L13_2
      L15_2 = L13_2.setUserString
      L17_2 = "create_fireworks"
      L18_2 = L10_1.reward_type
      L18_2 = L18_2._tostring
      L19_2 = L10_2.type
      L18_2 = L18_2[L19_2]
      L15_2(L16_2, L17_2, L18_2)
      L16_2 = L13_2
      L15_2 = L13_2.setUserString
      L17_2 = "item_amount"
      L18_2 = L10_2.amount
      L15_2(L16_2, L17_2, L18_2)
    end
    L16_2 = L13_2
    L15_2 = L13_2.eventMouseButtonClick
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_item_clicked
      L2_3 = L10_2
      L3_3 = L13_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "hot"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2.donate
  L7_2 = L7_2.is_hot
  if L7_2 then
    L6_2.visible = true
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "hot_count"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "x"
    L9_2 = A2_2.donate
    L9_2 = L9_2.is_hot
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
  else
    L6_2.visible = false
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "vip_points_tb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["vip_shop.base_gems_format"]
  L11_2 = L4_1.int_to_string
  L12_2 = A2_2.donate
  L12_2 = L12_2.vip_points
  L11_2 = L11_2(L12_2)
  L9_2.points = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L4_2.selected = false
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.product_is_buy
  L10_2 = A2_2.donate
  L10_2 = L10_2.id
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L3_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "completed"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = true
  else
    L3_2.visible = true
    L8_2 = A2_2.donate
    L8_2 = L8_2.localized_price
    L3_2.caption = L8_2
  end
end

L17_1.update_cell = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._soul_stone_reward
  if not L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.get_packs_info
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      return
    end
    L3_2 = L2_2.soul_stone_rew
    A0_2._soul_stone_reward = L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_buy_info"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_available_products
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = #L4_2
  L7_2 = #L3_2
  L6_2 = L6_2 - L7_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L4_2
  L6_2 = L6_2 - L5_2
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "action.repeat_legend_packs.buy_"
  L11_2 = L6_2
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L10_2 = "#0fe7ff"
  L11_2 = L6_2
  L12_2 = "#ffffff"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.num = L10_2
  L10_2 = L8_1.get_legend_hero_color
  L10_2 = L10_2()
  L8_2.color = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L2_2.caption = L7_2
  L7_2 = A0_2._progress_bar_anim
  if not L7_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "progress_bar"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "progress_bar_label"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = #L4_2
    L9_2 = L9_2 * 10
    L7_2.progressRange = L9_2
    L9_2 = L5_2 * 10
    L7_2.progressPosition = L9_2
    L9_2 = L5_2
    L10_2 = "/"
    L11_2 = #L4_2
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2.caption = L9_2
    A0_2.last_progress = L5_2
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "legend_item_container"
  L7_2 = L7_2(L8_2, L9_2)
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
  L10_2 = L5_1.fill_layout
  L11_2 = L7_2
  L12_2 = {}
  L13_2 = L9_2.def
  L13_2 = L13_2.soul_stone_id
  L12_2.id = L13_2
  L13_2 = A0_2._soul_stone_reward
  L12_2.amount = L13_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2.hero_scene
  L10_2 = L10_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "info_item_container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L5_1.fill_layout
  L12_2 = L10_2
  L13_2 = {}
  L14_2 = L9_2.def
  L14_2 = L14_2.soul_stone_id
  L13_2.id = L14_2
  L14_2 = A0_2._soul_stone_reward
  L13_2.amount = L14_2
  L14_2 = false
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = A0_2.hero_scene
  L11_2 = L11_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "take_btn"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L1_2
  L12_2 = L1_2.get_stone_id
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L11_2.stateSelected = true
  else
    L11_2.stateSelected = false
  end
end

L17_1.fill_progress_panel = L20_1

function L20_1(A0_2, ...)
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
    L9_2 = L9_1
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
      goto lbl_70
    end
  end
  L5_2 = 0
  ::lbl_70::
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L13_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
end

L17_1.update = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = ui_event_sound
  L7_2 = "purchase_crystall"
  L6_2(L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "items_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = 4
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L11_2 = L6_2.findWidget
    L13_2 = "item_container_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = L7_1.drop_rewards_widget
      L13_2 = L11_2
      L14_2 = A2_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = require
  L8_2 = "window.rune.random_rune_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = A5_2.drop_rune_rnd
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.wait_close
  L9_2(L10_2)
  L10_2 = A2_2
  L9_2 = A2_2.free
  L9_2(L10_2)
end

L17_1.drop_rewards = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = TRSTR
  L4_2 = L10_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A1_2.type
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2.type
  L5_2 = L10_1.extra_reward_type
  L5_2 = L5_2.rune_rnd
  if L4_2 == L5_2 then
    L4_2 = L8_1.quality_to_color
    L5_2 = A1_2.quality
    L4_2 = L4_2(L5_2)
    L5_2 = L8_1.quality_to_name
    L6_2 = A1_2.quality
    L5_2 = L5_2(L6_2)
    L6_2 = "#ffffff"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["rnd_rune.quality"]
    L6_2.quality = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = "\n"
    L7_2 = TRSTR
    L7_2 = L7_2["rune.descr"]
    L3_2 = L5_2 .. L6_2 .. L7_2
  else
    L4_2 = A1_2.type
    L5_2 = L10_1.extra_reward_type
    L5_2 = L5_2.item
    if L4_2 == L5_2 then
      L4_2 = L6_1.items
      L4_2 = L4_2.by_id
      L5_2 = A1_2.id
      L4_2 = L4_2[L5_2]
      L5_2 = L8_1.quality_to_color
      L6_2 = L4_2.quality
      L5_2 = L5_2(L6_2)
      L6_2 = L8_1.quality_to_name
      L7_2 = L4_2.quality
      L6_2 = L6_2(L7_2)
      L7_2 = "#ffffff"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2.rune_spark_quality
      L7_2.quality = L5_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L7_2 = "\n"
      L8_2 = TRSTR
      L8_2 = L8_2["rune_spark.descr"]
      L3_2 = L6_2 .. L7_2 .. L8_2
    end
  end
  L4_2 = A0_2.item_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L17_1.on_item_clicked = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = A0_2.action_name
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "action not active"
    L8_2 = A0_2.action_name
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.product_is_buy
  L9_2 = A1_2.donate
  L9_2 = L9_2.id
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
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
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.fill_data
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.progress_animate
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.fill_progress_panel
        L0_3(L1_3)
      end
      A0_2._lock_close = false
    end
    
    L7_2(L8_2, L9_2)
  else
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "scroll_w"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.redrawAllItems
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.fill_progress_panel
    L7_2(L8_2)
  end
end

L17_1.on_purchase_item = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L8_1.get_item_full_descr
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.item_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L17_1.show_item_popup = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.soul_stone_id
  L4_2 = A0_2
  L3_2 = A0_2.show_item_popup
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.on_legend_item_container_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_stone_id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.stateSelected = false
    L5_2 = L2_2
    L4_2 = L2_2.get_available_products
    L4_2, L5_2 = L4_2(L5_2)
    L6_2 = math
    L6_2 = L6_2.max
    L7_2 = #L5_2
    L8_2 = #L4_2
    L7_2 = L7_2 - L8_2
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = #L5_2
    L7_2 = L7_2 - L6_2
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L11_2 = "action.repeat_legend_packs.buy_"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L11_2 = "#0fe7ff"
    L12_2 = L7_2
    L13_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2.num = L11_2
    L11_2 = L8_1.get_legend_hero_color
    L11_2 = L11_2()
    L9_2.color = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2.item_popup
    L10_2 = L9_2
    L9_2 = L9_2.show_on_widget
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
    return
  end
  L4_2 = L15_1.action_get_bulk_reward
  L5_2 = {}
  L6_2 = A0_2.action_name
  L5_2.action_name = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = A0_2.action_name
    L6_2.mechanics = L7_2
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_vip_level
    L7_2 = L7_2(L8_2)
    L6_2.k3 = L7_2
    L7_2 = L8_1.stat_rewards
    L8_2 = L4_2.rewards
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.drop_stone_reward
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.progress_animate
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.fill_data
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.fill_progress_panel
    L7_2(L8_2)
  end
end

L17_1.on_take_btn_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "legend_item_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1.drop_widget
  L4_2 = L2_2
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.free
  L3_2(L4_2)
end

L17_1.drop_stone_reward = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.last_progress
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_available_products
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = #L4_2
  L7_2 = #L3_2
  L6_2 = L6_2 - L7_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress_bar"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_bar_label"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2._progress_bar_anim = true
    L0_3 = L5_2
    L1_3 = L1_2
    L0_3 = L0_3 - L1_3
    L0_3 = L0_3 * 10
    L1_3 = L6_2.progressPosition
    while true do
      L2_3 = L5_2
      L2_3 = L2_3 * 10
      if L1_3 == L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3 = L2_3()
      if 0 <= L0_3 then
        L3_3 = math
        L3_3 = L3_3.max
        L4_3 = L0_3 * L2_3
        L5_3 = 1
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = math
        L4_3 = L4_3.min
        L5_3 = L6_2.progressPosition
        L5_3 = L5_3 + L3_3
        L6_3 = L5_2
        L6_3 = L6_3 * 10
        L4_3 = L4_3(L5_3, L6_3)
        L6_2.progressPosition = L4_3
      else
        L3_3 = math
        L3_3 = L3_3.min
        L4_3 = L0_3 * L2_3
        L5_3 = -1
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = math
        L4_3 = L4_3.max
        L5_3 = L6_2.progressPosition
        L5_3 = L5_3 + L3_3
        L6_3 = L5_2
        L6_3 = L6_3 * 10
        L4_3 = L4_3(L5_3, L6_3)
        L6_2.progressPosition = L4_3
      end
      L1_3 = L6_2.progressPosition
    end
    A0_2._progress_bar_anim = nil
    L2_3 = L5_2
    L2_3 = L2_3 * 10
    L6_2.progressPosition = L2_3
    L2_3 = L5_2
    L2_3 = L2_3 * 10
    A0_2.last_progress = L2_3
    L2_3 = L5_2
    L3_3 = "/"
    L4_3 = L4_2
    L4_3 = #L4_3
    L2_3 = L2_3 .. L3_3 .. L4_3
    L7_2.caption = L2_3
  end
  
  L8_2(L9_2, L10_2)
end

L17_1.progress_animate = L20_1
return L17_1
