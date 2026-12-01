local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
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
L15_1 = "utils.animation"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.rewards_fill"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.hero_cell"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.season_battle.reward_popup"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "utils.unit_utils"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.anim.icon"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.parent_visible = false
L20_1.name = "legend_packs"
L21_1 = L0_1.class
L22_1 = L2_1
L21_1 = L21_1(L22_1)
L20_1.hero_scene_class = L21_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L21_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.scene_layout = "ui/actions/legend_action_hero_scene.layout"
end

L21_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.fill_resonance
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resonance_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skill_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.visible
  L3_2 = not L3_2
  L2_2.visible = L3_2
  L2_2 = L1_2.visible
  if L2_2 then
    L2_2 = L19_1.animate_widget
    L4_2 = L1_2
    L3_2 = L1_2.findWidget
    L5_2 = "resonance_icon"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L21_1.fill_resonance = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/legend_packs_window.layout"
  L1_2 = {}
  A0_2.elements = L1_2
  A0_2.action_name = "legend_packs"
  A0_2.cell_layout = "ui/actions/legend_packs_cell.layout"
end

L20_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.extra_data
  if L1_2 then
    L1_2 = "#ffe21d"
    L2_2 = TRSTR
    L2_2 = L2_2["actions.special_one_time_offer.title"]
    L1_2 = L1_2 .. L2_2
    if L1_2 then
      goto lbl_12
    end
  end
  L1_2 = TRSTR
  L1_2 = L1_2["action.legend_packs.title"]
  ::lbl_12::
  return L1_2
end

L20_1.get_caption = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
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
  L2_2 = L6_1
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
  L2_2 = A0_2.item_popup
  if not L2_2 then
    L2_2 = L12_1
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
  L2_2 = A0_2.skins_popup
  if not L2_2 then
    L2_2 = L12_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.skins_popup = L2_2
  end
  L2_2 = L17_1
  L3_2 = A0_2.root
  L4_2 = "legend_packs"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.hero_popup = L2_2
end

L20_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "benefit"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_benefit
  L2_2 = L2_2(L3_2)
  if L2_2 and 0 < L2_2 then
    L1_2.visible = true
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["newbie_offer.benefit"]
    L7_2 = A0_2
    L6_2 = A0_2.get_benefit
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 * 100
    L4_2.count = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L1_2.caption = L3_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "x_label"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = "x"
    L6_2 = A0_2
    L5_2 = A0_2.get_benefit
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
  else
    L1_2.visible = false
  end
end

L20_1.update_benefit = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.action
  L1_2 = L1_2.sale_def
  L1_2 = L1_2[1]
  L1_2 = L1_2.item_id
  L2_2 = L6_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L20_1.get_hero_def = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = 1.1
  return L1_2
end

L20_1.get_hero_scale = L22_1

function L22_1(A0_2)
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
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_type"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L18_1.is_unic
    L5_2 = A0_2.hero_def
    L5_2 = L5_2.id
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = TRSTR
      L4_2 = L4_2.unic_heroe_title
      L3_2.caption = L4_2
    end
  end
end

L20_1.load_hero = L22_1

function L22_1(A0_2)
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

L20_1.send_open_stat = L22_1

function L22_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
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

L20_1.on_show_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skins_popup
  if L1_2 then
    L1_2 = A0_2.skins_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = A0_2.action
  if L1_2 then
    L2_2 = L1_2.sale_def
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = L1_2.def
  if L2_2 then
    L2_2 = L1_2.def
    L2_2 = L2_2.is_new
    if L2_2 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "hit_action"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "hit_caption"
      L3_2 = L3_2(L4_2, L5_2)
      if L2_2 and L3_2 then
        L4_2 = application
        L4_2 = L4_2.resources
        L5_2 = L4_2
        L4_2 = L4_2.GetDelayedImage
        L6_2 = "gamedata/art/vip/icon_vip_best_buy.nxi"
        L4_2 = L4_2(L5_2, L6_2)
        L2_2.image = L4_2
        L2_2.visible = true
        L3_2.visible = true
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2.sale_def
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.donate
    L8_2 = L6_1.items
    L8_2 = L8_2.by_id
    L9_2 = L6_2.item_id
    L8_2 = L8_2[L9_2]
    if L7_2 and L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.fill_element
      L11_2 = L7_2
      L12_2 = L8_2
      L13_2 = L6_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.elements
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = A0_2.elements
  L3_2.elements_list = L4_2
  L3_2.window = A0_2
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.elements_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L3_2.getItemsCount = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.elements_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L3_2.getItemData = L4_2
  
  function L4_2(A0_3, A1_3)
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
      L0_4 = L3_2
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
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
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
  
  L3_2.updateWidget = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L2_2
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
  
  L3_2.on_mouse_clicked = L4_2
  L2_2.delegate = L3_2
end

L20_1.fill_data = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A3_2.amount
  L5_2 = A0_2.calc_stars_for_pack
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = A1_2.id
  L7_2.id = L8_2
  L7_2.def = A1_2
  L8_2 = L9_1
  L9_2 = L8_2
  L8_2 = L8_2.get_localized_price
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.localized_price = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.get_pack_benefit
  L10_2 = A1_2
  L11_2 = A0_2.extra_data
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.is_hot = L8_2
  L8_2 = A1_2.vip_points
  if not L8_2 then
    L8_2 = A1_2.gems
  end
  L7_2.vip_points = L8_2
  L6_2.donate = L7_2
  L7_2 = {}
  L8_2 = A2_2.id
  L7_2.id = L8_2
  L7_2.amount = L4_2
  L8_2 = L10_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L7_2.stars = L5_2
  L7_2.item_def = A2_2
  L8_2 = L6_1
  L9_2 = L8_2
  L8_2 = L8_2.get_hero_with_stone
  L10_2 = A2_2.id
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.hero_def = L8_2
  L6_2.item = L7_2
  L7_2 = A3_2.skin_id
  if L7_2 then
    L7_2 = A3_2.skin_id
    if 0 < L7_2 then
      L7_2 = L6_1.skins
      L7_2 = L7_2.by_id
      L8_2 = A3_2.skin_id
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = {}
        L9_2 = A3_2.skin_id
        L8_2.id = L9_2
        L9_2 = L10_1.reward_type
        L9_2 = L9_2.skin
        L8_2.type = L9_2
        L8_2.def = L7_2
        L6_2.skin = L8_2
      end
    end
  end
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.legend_packs
  L8_2 = {}
  L10_2 = L7_2
  L9_2 = L7_2.get_vip_bonus_gems
  L11_2 = A3_2.gems
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.count = L9_2
  L6_2.gems = L8_2
  return L6_2
end

L20_1.fill_element = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L7_2 = "item_name_tb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["high_hero_packs.item.text"]
  L9_2 = A2_2.item
  L9_2 = L9_2.stars
  L7_2.stars_count = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A2_2.skin
  if L7_2 then
    L7_2 = L8_1.skin_type_to_color
    L8_2 = A2_2.skin
    L8_2 = L8_2.def
    L8_2 = L8_2.type
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = TRSTR
    L10_2 = "hero_skin."
    L11_2 = L10_1.skin_types
    L11_2 = L11_2._tostring
    L12_2 = A2_2.skin
    L12_2 = L12_2.def
    L12_2 = L12_2.type
    L11_2 = L11_2[L12_2]
    L12_2 = "_skin"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L10_2 = "#ffffff\n"
    L11_2 = "+ "
    L12_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L5_2.caption = L8_2
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "element_name_tb"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2
    L10_2 = L8_1.get_skin_name
    L11_2 = A2_2.skin
    L11_2 = L11_2.id
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L8_2.caption = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.update_skin_cell
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = L6_1
    L8_2 = L7_2
    L7_2 = L7_2.get_hero_with_stone
    L9_2 = A2_2.item
    L9_2 = L9_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.caption = L6_2
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "element_name_tb"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_1.get_hero_name
    L10_2 = L7_2.id
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.update_item_cell
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "hot"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.donate
  L8_2 = L8_2.is_hot
  if L8_2 then
    L7_2.visible = true
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "hot_count"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "x"
    L10_2 = A2_2.donate
    L10_2 = L10_2.is_hot
    L9_2 = L9_2 .. L10_2
    L8_2.caption = L9_2
  else
    L7_2.visible = false
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "vip_points_tb"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L12_2 = A2_2.donate
  L12_2 = L12_2.def
  L12_2 = L12_2.vip_points
  L10_2.points = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L4_2.selected = false
  L3_2.visible = true
  L8_2 = A2_2.donate
  L8_2 = L8_2.localized_price
  L3_2.caption = L8_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "completed"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
end

L20_1.update_cell = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "resource_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L10_1.reward_type
  L5_2 = L5_2._tostring
  L6_2 = L10_1.reward_type
  L6_2 = L6_2.gems
  L5_2 = L5_2[L6_2]
  L4_2.resource_name = L5_2
  L5_2 = A2_2.gems
  L5_2 = L5_2.count
  L4_2.amount = L5_2
  L5_2 = L5_1.resource_cell
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "create_fireworks"
  L8_2 = L10_1.reward_type
  L8_2 = L8_2._tostring
  L9_2 = L10_1.reward_type
  L9_2 = L9_2.gems
  L8_2 = L8_2[L9_2]
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "item_amount"
  L8_2 = L4_2.amount
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L7_1.setup_button_click
  L6_2 = L3_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.item_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L3_2
    L3_3 = TRSTR
    L4_3 = L10_1.reward_type
    L4_3 = L4_3._tostring
    L5_3 = L10_1.reward_type
    L5_3 = L5_3.gems
    L4_3 = L4_3[L5_3]
    L3_3 = L3_3[L4_3]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
end

L20_1.fill_gems = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "item_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.need_hero
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L4_2.visible = true
    L3_2.visible = false
    L5_2 = L16_1.fill_reward
    L6_2 = L4_2
    L7_2 = A2_2.item
    L7_2 = L7_2.hero_def
    L7_2 = L7_2.id
    L5_2(L6_2, L7_2)
    L5_2 = L7_1.setup_button_click
    L6_2 = L4_2
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_hero_popup
      L2_3 = L4_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  else
    L4_2.visible = false
    L3_2.visible = true
    L5_2 = L5_1.fill_layout
    L6_2 = L3_2
    L7_2 = A2_2.item
    L5_2(L6_2, L7_2)
    L5_2 = L7_1.setup_button_click
    L6_2 = L3_2
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2.item_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L3_2
      L3_3 = L8_1.get_item_name
      L4_3 = A2_2.item
      L4_3 = L4_3.id
      L3_3, L4_3 = L3_3(L4_3)
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L20_1.fill_hero_quantums = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "element_item"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "element_skin"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "skin_descr_info"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L6_2 = A0_2._skin_animated
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.load_skin
    L8_2 = A1_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
    A0_2._skin_animated = true
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_hero_quantums
  L8_2 = L4_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "skin_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = L15_1.create_skin_item
  L8_2 = L6_2
  L9_2 = A2_2.skin
  L9_2 = L9_2.id
  L10_2 = "ui/player_cell/skin_small_reward.layout"
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L7_1.setup_button_click
  L8_2 = L6_2
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.item_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L6_2
    L3_3 = L8_1.get_skin_full_descr
    L4_3 = A2_2.skin
    L4_3 = L4_3.id
    L3_3, L4_3 = L3_3(L4_3)
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_gems
  L9_2 = L4_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L7_1.setup_button_click
  L8_2 = L5_2
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_skins_popup
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.skins_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L5_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2(L8_2, L9_2)
end

L20_1.update_skin_cell = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L6_1.skin_unlocks
  L2_2 = L2_2.by_id
  L3_2 = A1_2.skin
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.skins_popup
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "#0fe7ff"
  L5_2 = TRSTR
  L5_2 = L5_2["hero_skin.action_popup"]
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["hero_skin.action_popup"]
  L5_2.line_space = "\n"
  L5_2.color = "#0fe7ff"
  L7_2 = "#ffffff"
  L8_2 = L4_1.int_to_string
  L9_2 = L2_2.price
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L10_2 = "icon_"
  L11_2 = L10_1.currency
  L12_2 = L2_2.currency
  L11_2 = L11_2[L12_2]
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.skin_coins = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2.skins_popup
  L4_2 = L4_2.widget
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = 170
  L7_2 = 95
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
end

L20_1.update_skins_popup = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A1_2.item
  L3_2 = L3_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L3_1.instance
    L3_2 = L3_2.available
    L4_2 = L3_2
    L3_2 = L3_2.has_stones_for_hero
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_22
    end
  end
  L3_2 = false
  do return L3_2 end
  goto lbl_24
  ::lbl_22::
  L3_2 = true
  do return L3_2 end
  ::lbl_24::
end

L20_1.need_hero = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = L18_1.is_premium
  L5_2 = A2_2.item
  L5_2 = L5_2.hero_def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L8_1.get_legend_hero_color
    L5_2 = L5_2()
    if L5_2 then
      goto lbl_14
    end
  end
  L5_2 = "#ffffff"
  ::lbl_14::
  L3_2.color = L5_2
  L5_2 = L8_1.get_hero_name
  L6_2 = A2_2.item
  L6_2 = L6_2.hero_def
  L6_2 = L6_2.id
  L5_2 = L5_2(L6_2)
  L3_2.title = L5_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["high_hero_packs.caption"]
  L8_2 = A2_2.item
  L8_2 = L8_2.hero_def
  L8_2 = L8_2.initial_stars
  L9_2 = TRSTR
  L9_2 = L9_2.icon_star
  L8_2 = L8_2 .. L9_2
  L6_2.stars_count = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L3_2.description = L5_2
  L5_2 = A0_2.hero_popup
  L6_2 = L5_2
  L5_2 = L5_2.update_info
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.hero_popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L20_1.show_hero_popup = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "element_item"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "element_skin"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "skin_descr_info"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "info_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2._item_animated
  if not L7_2 then
    L7_2 = L7_1.create_legend_animation
    L8_2 = L3_2
    L9_2 = A0_2.thread
    L7_2(L8_2, L9_2)
    A0_2._item_animated = true
  end
  L8_2 = A0_2
  L7_2 = A0_2.fill_gems
  L9_2 = L6_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_hero_quantums
  L9_2 = L3_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
end

L20_1.update_item_cell = L22_1

function L22_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L20_1.baseclass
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
    A0_2.action = L2_2
    L4_2 = L6_1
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
  L6_2 = L13_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
end

L20_1.update = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "element_item"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "element_skin"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.visible
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.findWidget
    L8_2 = "hero_cell"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "item_cell"
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = L6_2.visible
      if L8_2 then
        L8_2 = L7_1.drop_widget
        L9_2 = L6_2
        L10_2 = A0_2
        L8_2(L9_2, L10_2)
      end
    end
    if L7_2 then
      L8_2 = L7_2.visible
      if L8_2 then
        L8_2 = L7_1.drop_widget
        L9_2 = L7_2
        L10_2 = A0_2
        L8_2(L9_2, L10_2)
      end
    end
    L8_2 = L7_1.drop_rewards
    L10_2 = L4_2
    L9_2 = L4_2.findWidget
    L11_2 = "info_panel"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  else
    L6_2 = L5_2.visible
    if L6_2 then
      L6_2 = L7_1.drop_rewards
      L8_2 = L5_2
      L7_2 = L5_2.findWidget
      L9_2 = "info_panel"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L7_2 = A2_2
  L6_2 = A2_2.free
  L6_2(L7_2)
end

L20_1.drop_rewards = L22_1

function L22_1(A0_2, A1_2, A2_2)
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
  L6_2 = A0_2.start_thread
  
  function L8_2()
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
      L1_3 = L0_3
      L0_3 = L0_3.redrawAllItems
      L0_3(L1_3)
    end
    A0_2._lock_close = false
  end
  
  L6_2(L7_2, L8_2)
end

L20_1.on_purchase_item = L22_1

function L22_1(A0_2, A1_2, A2_2)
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

L20_1.show_item_popup = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    L3_2 = type
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    if L3_2 == "table" then
      L3_2 = ipairs
      L4_2 = A2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.donate_id
        if L8_2 then
          L8_2 = L7_2.donate_id
          L9_2 = A1_2.id
          if L8_2 == L9_2 then
            L8_2 = L7_2.benefit
            if L8_2 then
              L8_2 = L7_2.benefit
              return L8_2
            end
          end
        end
      end
    end
  end
  L3_2 = A1_2.sale
  return L3_2
end

L20_1.get_pack_benefit = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.action
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2.sale_def
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_pack_benefit
    L10_2 = L7_2.donate
    L11_2 = A0_2.extra_data
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 and L2_2 < L8_2 then
      L2_2 = L8_2
    end
  end
  return L2_2
end

L20_1.get_benefit = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.evolve_levels
  L1_2 = L1_2.by_id_sorted
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L6_2 = L6_2.summon_fragments
    if A0_2 < L6_2 then
      L6_2 = L5_2 - 1
      return L6_2
    end
  end
  L2_2 = #L1_2
  return L2_2
end

L20_1.calc_stars_for_pack = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hero_scene_w"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "anim_scene_w"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.skin
  L5_2 = L5_2.def
  L5_2 = L5_2.type
  L6_2 = L10_1.skin_types
  L6_2 = L6_2.epic
  if L5_2 == L6_2 then
    L5_2 = "purple_glow.nxa"
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = "green_glow.nxa"
  ::lbl_18::
  L6_2 = L6_1.skins
  L6_2 = L6_2.by_id
  L7_2 = A2_2.skin
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.skelet
  L7_2 = L8_1.get_skelet_fly_tr
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2.height
  L8_2 = L7_2 * L8_2
  L9_2 = L7_1.create_delayed_container
  L10_2 = {}
  L11_2 = {}
  L12_2 = 0
  L13_2 = -50
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.pos = L11_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Vector2f
  L12_2 = L3_2.width
  L12_2 = L12_2 * 0.5
  L13_2 = L3_2.height
  L13_2 = L13_2 * 0.85
  L13_2 = L13_2 + L8_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.Translate = L11_2
  L11_2 = L14_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L6_2
  L12_2.shared = true
  L13_2 = L6_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L6_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 * 0.8
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Container
  L12_2 = L12_2()
  L13_2 = L14_1.load_skeleton_animation
  L14_2 = {}
  L14_2.scale = 0.15
  L15_2 = "/images/animations/"
  L16_2 = L5_2
  L15_2 = L15_2 .. L16_2
  L14_2.skelet = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L11_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Start"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L3_2
  L14_2 = L3_2.eventMouseButtonClick
  
  function L16_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L6_1.units
    L0_3 = L0_3.by_id
    L1_3 = A2_2.skin
    L1_3 = L1_3.def
    L1_3 = L1_3.hero_id
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3.tap_preview_anim
    if L1_3 == "" then
      L1_3 = "Cheer"
      if L1_3 then
        goto lbl_14
      end
    end
    L1_3 = L0_3.tap_preview_anim
    ::lbl_14::
    L2_3 = L11_2.controller
    L3_3 = L2_3
    L2_3 = L2_3.StartAnimation
    L4_3 = L1_3
    L5_3 = 1
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L11_2.controller
    L3_3 = L2_3
    L2_3 = L2_3.AddAnimation
    L4_3 = "Idle"
    L5_3 = 0
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L14_2(L15_2, L16_2)
  L4_2.object = L12_2
  L15_2 = L12_2
  L14_2 = L12_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  L3_2.object = L9_2
  L15_2 = L9_2
  L14_2 = L9_2.AddObject
  L16_2 = L11_2.container
  L14_2(L15_2, L16_2)
end

L20_1.load_skin = L22_1
return L20_1
