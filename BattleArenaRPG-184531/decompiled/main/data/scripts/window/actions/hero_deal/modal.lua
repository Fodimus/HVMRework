local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.iap"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.constants"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "utils.time"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.hero_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.unit_utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.rewards_fill"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.actions.hero_deal.choose_skin_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.rewards_info_popup"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.notification_popup"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "client.units_controller"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.hire_hero.hire_one_hero_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.heroes_info.hero_not_opened_modal"
L23_1 = L23_1(L24_1)
L24_1 = L1_1.class
L25_1 = L2_1
L24_1 = L24_1(L25_1)
L24_1.name = "hero_deal_wnd"

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_deal/window.layout"
  L1_2 = {}
  A0_2._item_widgets = L1_2
  L1_2 = {}
  A0_2.skeletons = L1_2
  A0_2._time = 1
  A0_2._scroll_lock = 0
  L1_2 = {}
  A0_2.hero_skins = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_data
  L1_2(L2_2)
end

L24_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_deal
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.reskin
  if not L5_2 then
    L5_2 = "defoult"
  end
  A0_2.reskin = L5_2
  L6_2 = L1_2
  L5_2 = L1_2.get_user_profile_data
  L7_2 = "hero_deal_info"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L4_2.def
  L6_2 = L6_2.packs_id
  A0_2.pack_ids = L6_2
  L6_2 = {}
  A0_2.pack_id_to_slot = L6_2
  L6_2 = ipairs
  L7_2 = A0_2.pack_ids
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L9_2 <= 2 then
      L11_2 = A0_2.pack_id_to_slot
      L11_2[L10_2] = L9_2
    end
  end
  L6_2 = L4_2.def
  L6_2 = L6_2.id
  L7_2 = L5_2.action_id
  if L6_2 ~= L7_2 then
    L6_2 = {}
    L7_2 = L4_2.def
    L7_2 = L7_2.id
    L6_2.action_id = L7_2
    L6_2.pool_id = nil
    L6_2.pool = nil
    L7_2 = {}
    L6_2.choosed_skins = L7_2
    L6_2.last_hero = nil
    L5_2 = L6_2
  end
  L7_2 = L3_2
  L6_2 = L3_2.get_hero_pool
  L8_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  A0_2._action_end_at = L8_2
  if not L6_2 then
    return
  end
  L9_2 = L6_2.heroes_id
  A0_2.hero_pool = L9_2
  L9_2 = L5_2.pool_id
  L10_2 = L6_2.id
  if L9_2 ~= L10_2 then
    L9_2 = {}
    L10_2 = ipairs
    L11_2 = A0_2.hero_pool
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L9_2[L13_2] = L14_2
    end
    L10_2 = L6_2.id
    L5_2.pool_id = L10_2
    L5_2.pool = L9_2
    L11_2 = L1_2
    L10_2 = L1_2.set_user_profile_data
    L12_2 = "hero_deal_info"
    L13_2 = L5_2
    L10_2(L11_2, L12_2, L13_2)
  end
  A0_2.action = L4_2
end

L24_1.set_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.hero_pool
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.action
  L2_2 = L2_2.def
  L2_2 = L2_2.bg_art
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = "shared/gamedata/art/actions/"
  L5_2 = L2_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L1_2.background = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wnd_title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "hero_deal.wnd.caption_"
  L6_2 = A0_2.reskin
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = L13_1
  L4_2 = A0_2.root
  L5_2 = "hero_deal"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.popup = L3_2
  L3_2 = L20_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/baloon_title.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.tags_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_packs
  L3_2(L4_2)
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_list"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.units_list_scroll = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_heroes_buttons
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_start_selection
  L3_2(L4_2)
end

L24_1.on_show = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = 1
  L2_2 = 2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.pack_ids
    L5_2 = L5_2[L4_2]
    L6_2 = L0_1.hero_deal_packs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "pack_"
    L10_2 = L4_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/actions/hero_deal/skin_pack.layout"
    L11_2 = ""
    L12_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L9_2 = A0_2._item_widgets
    L10_2 = L6_2.donate_id
    L9_2[L10_2] = L8_2
    L9_2 = L6_1.setup_button_click
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "pack_base"
    L10_2 = L10_2(L11_2, L12_2)
    
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.open_skin_picker
      L2_3 = L6_2.donate_id
      L0_3(L1_3, L2_3)
    end
    
    L9_2(L10_2, L11_2)
    L9_2 = L6_1.setup_button_click
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "switch"
    L10_2 = L10_2(L11_2, L12_2)
    
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.open_skin_picker
      L2_3 = L6_2.donate_id
      L0_3(L1_3, L2_3)
    end
    
    L9_2(L10_2, L11_2)
    L9_2 = L6_1.setup_button_click
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "buy"
    L10_2 = L10_2(L11_2, L12_2)
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_3.stateSelected
      if not L1_3 then
        L1_3 = L8_2
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "empty_skin"
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = L3_1.instance
          L2_3 = L2_3.advisor
          L3_3 = L2_3
          L2_3 = L2_3.show_advise
          L4_3 = L1_3.absoluteRect
          L2_3(L3_3, L4_3)
        end
        return
      end
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_purchase_click
      L3_3 = L6_2.id
      L4_3 = L8_2
      L5_3 = "show_skin_"
      L6_3 = L4_2
      L5_3 = L5_3 .. L6_3
      L5_3 = A0_2[L5_3]
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "old_skin"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "info"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L6_1.setup_button_click
    L11_2 = L9_2
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_old_skin_popup
      L3_3 = A0_3
      L4_3 = L4_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L10_2(L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "empty_skin"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = "gamedata/art/actions/blank_silhouette.nxi"
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.image = L11_2
  end
end

L24_1.load_packs = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 1
  L2_2 = A0_2.hero_pool
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = {}
    L6_2 = "hero_"
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L5_2.name = L6_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L3_3 = A1_3
      L2_3 = A1_3.createWidget
      L4_3 = "Widget"
      L5_3 = "nx_small_hero_cell_with_level"
      L6_3 = MyGUI
      L6_3 = L6_3.IntCoord
      L7_3 = 0
      L8_3 = 0
      L9_3 = 46
      L10_3 = 46
      L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3)
      L7_3 = MyGUI
      L7_3 = L7_3.Align
      L8_3 = "Top Left"
      L7_3 = L7_3(L8_3)
      L8_3 = ""
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      A0_3.btn = L2_3
      L2_3 = A0_3.btn
      L3_3 = L2_3
      L2_3 = L2_3.eventMouseButtonClick
      
      function L4_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.on_select_hero
        L2_4 = A0_3
        L0_4(L1_4, L2_4)
      end
      
      L2_3(L3_3, L4_3)
    end
    
    L5_2.create_select_btn = L6_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = A0_3.btn
      if L2_3 then
        L2_3 = A0_3.btn
        L3_3 = MyGUI
        L3_3 = L3_3.IntPoint
        L4_3 = A1_3.x
        L5_3 = A1_3.y
        L3_3 = L3_3(L4_3, L5_3)
        L2_3.position = L3_3
        L2_3 = A1_3.y
        L2_3 = L2_3 + 48
        A1_3.y = L2_3
      end
    end
    
    L5_2.update_select_btn = L6_2
    
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L1_3 = A0_3.btn
      L1_3 = L1_3.position
      L2_3 = A0_3.btn
      L2_3 = L2_3.size
      L3_3 = 50
      L4_3 = 50
      L5_3 = L1_3.left
      L6_3 = L1_3.top
      L7_3 = L2_3.height
      L7_3 = L4_3 - L7_3
      L7_3 = L7_3 / 2
      L6_3 = L6_3 - L7_3
      L7_3 = A0_3.btn
      L8_3 = MyGUI
      L8_3 = L8_3.IntPoint
      L9_3 = L5_3
      L10_3 = L6_3
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.position = L8_3
      L7_3 = A0_3.btn
      L8_3 = MyGUI
      L8_3 = L8_3.IntSize
      L9_3 = L3_3
      L10_3 = L4_3
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.size = L8_3
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.load_local_data
      L7_3(L8_3)
      L7_3 = A0_2.pack_ids
      L7_3 = L7_3[1]
      L8_3 = A0_2.pack_ids
      L8_3 = L8_3[2]
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.set_skin_pick
      L11_3 = L0_1.hero_deal_packs
      L11_3 = L11_3.by_id
      L11_3 = L11_3[L7_3]
      L9_3(L10_3, L11_3)
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.set_skin_pick
      L11_3 = L0_1.hero_deal_packs
      L11_3 = L11_3.by_id
      L11_3 = L11_3[L8_3]
      L9_3(L10_3, L11_3)
      L9_3 = A0_2
      L10_3 = L9_3
      L9_3 = L9_3.fill_double_pack_type_skin
      L9_3(L10_3)
    end
    
    L5_2.activate = L6_2
    
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L1_3 = A0_3.btn
      L1_3 = L1_3.position
      L2_3 = A0_3.btn
      L2_3 = L2_3.size
      L3_3 = 46
      L4_3 = 46
      L5_3 = L1_3.left
      L6_3 = L1_3.top
      L7_3 = L2_3.height
      L7_3 = L7_3 - L4_3
      L7_3 = L7_3 / 2
      L6_3 = L6_3 + L7_3
      L7_3 = A0_3.btn
      L8_3 = MyGUI
      L8_3 = L8_3.IntPoint
      L9_3 = L5_3
      L10_3 = L6_3
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.position = L8_3
      L7_3 = A0_3.btn
      L8_3 = MyGUI
      L8_3 = L8_3.IntSize
      L9_3 = L3_3
      L10_3 = L4_3
      L8_3 = L8_3(L9_3, L10_3)
      L7_3.size = L8_3
      L7_3 = ipairs
      L8_3 = A0_2.skeletons
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = L11_3.controller
        if L12_3 then
          L13_3 = L11_3
          L12_3 = L11_3.stop_last_sound
          L12_3(L13_3)
          L12_3 = A0_2.thread
          if L12_3 then
            L12_3 = A0_2.thread
            L13_3 = L12_3
            L12_3 = L12_3.RemoveThread
            L14_3 = L11_3.controller
            L12_3(L13_3, L14_3)
          end
          L12_3 = L11_3.controller
          L13_3 = L12_3
          L12_3 = L12_3.Clear
          L12_3(L13_3)
          L11_3.controller = nil
        end
      end
      L7_3 = {}
      A0_2.skeletons = L7_3
      A0_2.show_skin_1 = nil
      A0_2.show_skin_2 = nil
    end
    
    L5_2.deactivate = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.add_hero_item
    L8_2 = L5_2
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L24_1.fill_data = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.create_select_btn
  L5_2 = A0_2.units_list_scroll
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.hero_pool
  L3_2 = L3_2[A2_2]
  A1_2.hero_id = L3_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L4_2 = L4_2[L3_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_unlocked
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.dump
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1
    L7_2 = L6_2
    L6_2 = L6_2.find_default_skin
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2.id
    L5_2.active_skin = L6_2
    L6_2 = L15_1.fill_layout
    L7_2 = A1_2.btn
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  else
    L5_2 = L15_1.fill_reward
    L6_2 = A1_2.btn
    L7_2 = L3_2
    L8_2 = 1
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A1_2.btn
    L6_2 = L5_2
    L5_2 = L5_2.findSkinWidget
    L7_2 = "hero_stars"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A1_2.btn
    L6_2 = L5_2
    L5_2 = L5_2.findSkinWidget
    L7_2 = "level_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.heroes
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L24_1.add_hero_item = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.units_list_scroll
  L2_2 = 0
  L3_2 = 4
  L4_2 = {}
  L4_2.x = L2_2
  L4_2.y = L3_2
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A0_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.update_select_btn
    L13_2 = L4_2
    L11_2(L12_2, L13_2)
    L5_2 = L5_2 + 1
  end
  L6_2 = {}
  L7_2 = L1_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = L4_2.y
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L1_2.canvasSize = L6_2
  L1_2.manualScroll = true
end

L24_1.setup_heroes_buttons = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.current_hero
  L1_2 = L1_2.hero_id
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.dump
    L3_2 = L3_2(L4_2)
    L4_2 = L21_1.set_full_fields
    L5_2 = L3_2
    L6_2 = nil
    L7_2 = {}
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L22_1
    L6_2 = {}
    L7_2 = L4_2
    L6_2[1] = L7_2
    L7_2 = L1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.show
    L5_2(L6_2)
  else
    L3_2 = L23_1
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  end
end

L24_1.on_main_anim_scene_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L3_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "hero_deal"
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.active
  if not L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.close
    L8_2(L9_2)
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L0_1.hero_deal_packs
    L0_3 = L0_3.by_id
    L1_3 = A1_2
    L0_3 = L0_3[L1_3]
    L1_3 = {}
    L2_3 = A3_2
    if L2_3 then
      L2_3 = A3_2.id
      if L2_3 then
        goto lbl_13
      end
    end
    L2_3 = 0
    ::lbl_13::
    L3_3 = A4_2
    if L3_3 then
      L3_3 = A4_2.id
      if L3_3 then
        goto lbl_20
      end
    end
    L3_3 = 0
    ::lbl_20::
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    L2_3 = {}
    L2_3.action = "hero_deal"
    L2_3.pack_id = nil
    L3_3 = table
    L3_3 = L3_3.concat
    L4_3 = L1_3
    L5_3 = ";"
    L3_3 = L3_3(L4_3, L5_3)
    L2_3.data = L3_3
    A0_2.lock_close = true
    L3_3 = L10_1.show
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["guild.applying_command"]
    L4_3.text = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = L5_2
    L5_3 = L4_3
    L4_3 = L4_3.exec_sync_command
    L6_3 = L11_1.action_set_pack
    L7_3 = L2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
    L5_3 = L3_3
    L4_3 = L3_3.close
    L4_3(L5_3)
    L4_3 = L9_1.purchas_item_select
    L5_3 = L0_3.donate
    L6_3 = A0_2
    L7_3 = A2_2
    L8_3 = true
    L4_3(L5_3, L6_3, L7_3, L8_3)
    A0_2.lock_close = false
  end
  
  L8_2(L9_2, L10_2)
end

L24_1.on_purchase_click = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L6_1.drop_rewards
    L6_2 = L4_2
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = 1
    L6_2 = 2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "pack_"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.findWidget
      L12_2 = "rewards_container"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L6_1.drop_rewards
      L12_2 = L10_2
      L13_2 = A2_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = A0_2.hero_skins
  L6_2 = A0_2.current_hero
  L6_2 = L6_2.hero_id
  L5_2[L6_2] = nil
end

L24_1.drop_rewards = L25_1

function L25_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tags_popup
  if L1_2 then
    L1_2 = A0_2.tags_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L24_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L24_1.on_close = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L24_1.on_close_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._action_end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    if L4_2 < 0 then
      A0_2._need_close = true
      L4_2 = 0
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L14_1.timediff_tostring
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2._animate_scroll_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L24_1.update = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "hero_deal_info"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.last_hero
  if L2_2 then
    L3_2 = ipairs
    L4_2 = A0_2.heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.hero_id
      if L2_2 == L8_2 then
        A0_2.current_hero = L7_2
        L9_2 = A0_2
        L8_2 = A0_2.on_select_hero
        L10_2 = A0_2.current_hero
        L11_2 = true
        L8_2(L9_2, L10_2, L11_2)
        return
      end
    end
  end
  L3_2 = A0_2.heroes
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A0_2.current_hero
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.on_select_hero
      L5_2 = A0_2.heroes
      L5_2 = L5_2[1]
      L6_2 = true
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L24_1.add_start_selection = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "main_hero"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "buy"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.show_skin_1
  if L3_2 then
    L3_2 = A0_2.show_skin_2
  end
  L2_2.stateSelected = L3_2
end

L24_1.update_double_pack_bnt = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "main_hero"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.current_hero
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.pack_ids
  L3_2 = L3_2[3]
  if not L3_2 then
    L3_2 = A0_2.pack_ids
    L4_2 = A0_2.pack_ids
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
  end
  L4_2 = L0_1.hero_deal_packs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.find_default_skin
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.load_animation
  L8_2 = 1.2
  L9_2 = L5_2.skelet
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "main_anim_scene"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L4_2.id
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L0_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  L7_2 = L1_1.copy_list
  L8_2 = L6_2.tags
  L7_2 = L7_2(L8_2)
  L8_2 = L1_1.filter
  L9_2 = L7_2
  
  function L10_2(A0_3)
    local L1_3
    L1_3 = A0_3 ~= "doctor"
    return L1_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L6_1.setup_tags_panel
  L9_2 = L7_2
  L8_2(L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "main_hero_name"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L5_1.get_hero_name
  L10_2 = L2_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = L12_1.unit_role
  L8_2 = L8_2._tostring
  L9_2 = L6_2.role
  L8_2 = L8_2[L9_2]
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "main_hero_role"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["hero.role.descr_format"]
  L13_2 = TRSTR
  L14_2 = "hero.role."
  L15_2 = L8_2
  L14_2 = L14_2 .. L15_2
  L13_2 = L13_2[L14_2]
  L11_2.value = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "buy"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.show_skin_1
  if L10_2 then
    L10_2 = A0_2.show_skin_2
  end
  L9_2.stateSelected = L10_2
  L10_2 = L8_1
  L11_2 = L10_2
  L10_2 = L10_2.get_localized_price
  L12_2 = L4_2.donate
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.caption = L10_2
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "vip_points"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L1_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["vip_shop.base_gems_format"]
  L14_2 = L4_2.donate
  L14_2 = L14_2.vip_points
  L12_2.points = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L10_2.caption = L11_2
  L11_2 = L1_2
  L10_2 = L1_2.findWidget
  L12_2 = "benefit_panel"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L4_2.donate
  L11_2 = L11_2.sale
  if L11_2 then
    L11_2 = L4_2.donate
    L11_2 = L11_2.sale
    if 0 < L11_2 then
      L10_2.visible = true
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "x_label"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L4_2.donate
      L12_2 = L12_2.sale
      L13_2 = "x"
      L14_2 = L12_2
      L13_2 = L13_2 .. L14_2
      L11_2.caption = L13_2
      L14_2 = L10_2
      L13_2 = L10_2.findWidget
      L15_2 = "benefit"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L1_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["newbie_offer.benefit"]
      L17_2 = L12_2 * 100
      L15_2.count = L17_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L13_2.caption = L14_2
  end
  else
    L10_2.visible = false
  end
end

L24_1.fill_double_pack_type_skin = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.pack_id_to_slot
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = "show_skin_"
  L4_2 = L2_2
  L3_2 = L3_2 .. L4_2
  L3_2 = A0_2[L3_2]
  L4_2 = A1_2.donate_id
  L5_2 = A0_2._item_widgets
  L5_2 = L5_2[L4_2]
  L7_2 = A0_2
  L6_2 = A0_2.fill_pack_type_skin
  L8_2 = L4_2
  L9_2 = L3_2
  L10_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L24_1.set_skin_pick = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L4_2 = A0_2.current_hero
  L4_2 = L4_2.hero_id
  L5_2 = L0_1.hero_deal_packs
  L5_2 = L5_2.by_donate_id
  L5_2 = L5_2[A1_2]
  L7_2 = A3_2
  L6_2 = A3_2.findWidget
  L8_2 = "buy"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L7_2 = not A2_2
  L7_2 = not L7_2
  L6_2.stateSelected = L7_2
  L7_2 = L8_1
  L8_2 = L7_2
  L7_2 = L7_2.get_localized_price
  L9_2 = L5_2.donate
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.caption = L7_2
  L8_2 = A3_2
  L7_2 = A3_2.findWidget
  L9_2 = "vip_points"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L1_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["vip_shop.base_gems_format"]
  L11_2 = L5_2.donate
  L11_2 = L11_2.vip_points
  L9_2.points = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A3_2
  L7_2 = A3_2.findWidget
  L9_2 = "empty_skin"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A3_2
  L8_2 = A3_2.findWidget
  L10_2 = "anim_scene"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A3_2
  L9_2 = A3_2.findWidget
  L11_2 = "choose_lb"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = not A2_2
  L9_2.visible = L10_2
  L10_2 = not A2_2
  L7_2.visible = L10_2
  L10_2 = not A2_2
  L10_2 = not L10_2
  L8_2.visible = L10_2
  if A2_2 then
    L11_2 = A3_2
    L10_2 = A3_2.findWidget
    L12_2 = "empty_skin"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    L11_2 = A3_2
    L10_2 = A3_2.findWidget
    L12_2 = "hero_name"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L5_1.get_hero_name
    L12_2 = L4_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L10_2 = L5_1.skin_type_to_color
    L11_2 = A2_2.type
    L10_2 = L10_2(L11_2)
    L12_2 = A3_2
    L11_2 = A3_2.findWidget
    L13_2 = "skin_name"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L10_2
    L13_2 = L5_1.get_skin_name
    L14_2 = A2_2.id
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L11_2.caption = L12_2
    L12_2 = A0_2
    L11_2 = A0_2.load_animation
    L13_2 = 1
    L14_2 = A2_2.skelet
    L15_2 = L8_2
    L16_2 = L5_2.id
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  else
    L10_2 = A0_2.pack_id_to_slot
    L11_2 = L5_2.id
    L10_2 = L10_2[L11_2]
    L12_2 = A3_2
    L11_2 = A3_2.findWidget
    L13_2 = "hero_name"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L13_2 = "hero_deal.wnd.pack_"
    L14_2 = L10_2
    L15_2 = ".name"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L11_2.caption = L12_2
    L12_2 = A3_2
    L11_2 = A3_2.findWidget
    L13_2 = "skin_name"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.caption = ""
  end
  L11_2 = A3_2
  L10_2 = A3_2.findSkinWidget
  L12_2 = "frame_gray"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A3_2
  L11_2 = A3_2.findSkinWidget
  L13_2 = "frame_gold"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_2.id
  L12_2 = L12_2 == 1
  L10_2.visible = L12_2
  L12_2 = L10_2.visible
  L12_2 = not L12_2
  L11_2.visible = L12_2
  L13_2 = A3_2
  L12_2 = A3_2.findWidget
  L14_2 = "old_skin"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A3_2
  L13_2 = A3_2.findWidget
  L15_2 = "switch"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = not A2_2
  L14_2 = not L14_2
  L13_2.visible = L14_2
  L12_2.visible = false
  if A2_2 then
    L14_2 = L3_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.heroes
    L14_2 = L14_2[L4_2]
    L16_2 = L14_2
    L15_2 = L14_2.is_unlocked
    L15_2 = L15_2(L16_2)
    if L15_2 then
      L15_2 = A0_2.hero_skins
      L15_2 = L15_2[L4_2]
      if not L15_2 then
        L16_2 = L14_2
        L15_2 = L14_2.get_skins
        L15_2 = L15_2(L16_2)
      end
      L16_2 = A0_2.hero_skins
      L17_2 = L15_2 or L17_2
      if not L15_2 then
        L17_2 = {}
      end
      L16_2[L4_2] = L17_2
      L16_2 = ipairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = L20_2.id
        L22_2 = A2_2.id
        if L21_2 == L22_2 then
          L12_2.visible = true
          L22_2 = L12_2
          L21_2 = L12_2.getChildCount
          L21_2 = L21_2(L22_2)
          L22_2 = {}
          L23_2 = 1
          L24_2 = L21_2
          L25_2 = 1
          for L26_2 = L23_2, L24_2, L25_2 do
            L27_2 = table
            L27_2 = L27_2.insert
            L28_2 = L22_2
            L30_2 = L12_2
            L29_2 = L12_2.getChildAt
            L31_2 = L26_2 - 1
            L29_2, L30_2, L31_2 = L29_2(L30_2, L31_2)
            L27_2(L28_2, L29_2, L30_2, L31_2)
          end
          L23_2 = L6_1.center_widgets_in_container_h
          L24_2 = L12_2
          L25_2 = L22_2
          L26_2 = 2
          L27_2 = nil
          L23_2(L24_2, L25_2, L26_2, L27_2)
          break
        end
      end
    end
  end
  L15_2 = A0_2
  L14_2 = A0_2.update_pack_type_skin
  L16_2 = A1_2
  L17_2 = A2_2
  L18_2 = A3_2
  L14_2(L15_2, L16_2, L17_2, L18_2)
end

L24_1.fill_pack_type_skin = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = L6_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = -50
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = A3_2.width
  L8_2 = A3_2.height
  L9_2 = L5_1.get_skelet_fly_tr
  L10_2 = A2_2
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L7_2 * 0.5
  L12_2 = L8_2 * 0.85
  L13_2 = L9_2 * L8_2
  L12_2 = L12_2 + L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.Translate = L10_2
  L10_2 = L0_1
  L11_2 = L10_2
  L10_2 = L10_2.get_animations_info
  L12_2 = A2_2
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2.scale
  L11_2 = L4_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = A2_2
  L12_2.shared = true
  L13_2 = L10_2 * A1_2
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  L12_2 = L11_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = A0_2.skeletons
  L12_2[A4_2] = L11_2
  L13_2 = L5_2
  L12_2 = L5_2.AddObject
  L14_2 = L11_2.container
  L12_2(L13_2, L14_2)
  A3_2.object = L5_2
end

L24_1.load_animation = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = L3_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.hero_deal
  L6_2 = L4_2.model
  L6_2 = L6_2.heroes
  L7_2 = A0_2.current_hero
  L7_2 = L7_2.hero_id
  L6_2 = L6_2[L7_2]
  L7_2 = L0_1.hero_deal_packs
  L7_2 = L7_2.by_donate_id
  L7_2 = L7_2[A1_2]
  if not L7_2 then
    return
  end
  L8_2 = {}
  L10_2 = L6_2
  L9_2 = L6_2.is_unlocked
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = {}
    L12_2 = L12_1.reward_type
    L12_2 = L12_2.item
    L11_2.type = L12_2
    L13_2 = L6_2
    L12_2 = L6_2.get_stones_for_open
    L12_2 = L12_2(L13_2)
    L11_2.amount = L12_2
    L13_2 = L6_2
    L12_2 = L6_2.get_stone_item_def
    L12_2 = L12_2(L13_2)
    L12_2 = L12_2.id
    L11_2.id = L12_2
    L9_2(L10_2, L11_2)
  else
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = {}
    L12_2 = L12_1.reward_type
    L12_2 = L12_2.hero
    L11_2.type = L12_2
    L11_2.amount = 1
    L12_2 = A0_2.current_hero
    L12_2 = L12_2.hero_id
    L11_2.id = L12_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = ipairs
  L10_2 = L7_2.variants
  L10_2 = L10_2.by_n_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L12_1.extra_reward_type
    L15_2 = L15_2.gems
    if L14_2 == L15_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = {}
      L17_2 = L13_2.type
      L16_2.type = L17_2
      L17_2 = L4_2.model
      L17_2 = L17_2.user
      L18_2 = L17_2
      L17_2 = L17_2.get_vip_bonus_gems
      L19_2 = L13_2.amount
      L17_2 = L17_2(L18_2, L19_2)
      L16_2.amount = L17_2
      L14_2(L15_2, L16_2)
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = {}
      L17_2 = L13_2.type
      L16_2.type = L17_2
      L17_2 = L13_2.amount
      L16_2.amount = L17_2
      L14_2(L15_2, L16_2)
    end
  end
  L10_2 = A3_2
  L9_2 = A3_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L8_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = MyGUI
    L16_2 = L16_2.LayoutManager
    L16_2 = L16_2.getInstancePtr
    L16_2 = L16_2()
    L17_2 = L16_2
    L16_2 = L16_2.loadLayout
    L18_2 = "ui/treasure/reward_empty.layout"
    L19_2 = ""
    L20_2 = L9_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = L16_2[1]
    L18_2 = L16_2
    L17_2 = L16_2.setUserString
    L19_2 = "dnt_destroy"
    L20_2 = "true"
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = L17_1.prepear_reward_data
    L18_2 = L15_2
    L17_2 = L17_2(L18_2)
    L18_2 = L17_1.fill_event_reward
    L19_2 = L16_2
    L20_2 = L17_2
    L21_2 = {}
    L21_2.is_mini = true
    L21_2.TextAlign = "HCenter Bottom"
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L10_2
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = L6_1.setup_button_click
    L19_2 = L16_2
    
    function L20_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L19_1.get_reward_info
      L1_3 = L17_2
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L1_3 = L0_3.title
        if L1_3 then
          L1_3 = A0_2.popup
          L2_3 = L1_3
          L1_3 = L1_3.update_info
          L3_3 = L0_3
          L1_3(L2_3, L3_3)
          L1_3 = A0_2.popup
          L1_3 = L1_3.root
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = L16_2
          L1_3(L2_3, L3_3)
        end
      end
    end
    
    L18_2(L19_2, L20_2)
  end
  L11_2 = L6_1.center_widgets_in_container_h
  L12_2 = L9_2
  L13_2 = L10_2
  L14_2 = nil
  L15_2 = nil
  L11_2(L12_2, L13_2, L14_2, L15_2)
end

L24_1.update_pack_type_skin = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "hero_deal_info"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.current_hero
  L3_2 = L3_2.hero_id
  L2_2.last_hero = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.set_user_profile_data
  L5_2 = "hero_deal_info"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_2.choosed_skins
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.hero_id
    L11_2 = A0_2.current_hero
    L11_2 = L11_2.hero_id
    if L10_2 == L11_2 then
      L4_2 = L9_2.skins
      break
    end
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.idx
    if L12_2 == 1 then
      L5_2 = L11_2.skin_id
    else
      L12_2 = L11_2.idx
      if L12_2 == 2 then
        L6_2 = L11_2.skin_id
      end
    end
  end
  if L5_2 then
    L7_2 = L0_1.skins
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L5_2]
    if L7_2 then
      goto lbl_57
    end
  end
  L7_2 = nil
  ::lbl_57::
  A0_2.show_skin_1 = L7_2
  if L6_2 then
    L7_2 = L0_1.skins
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      goto lbl_66
    end
  end
  L7_2 = nil
  ::lbl_66::
  A0_2.show_skin_2 = L7_2
end

L24_1.load_local_data = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.current_hero
  if L3_2 then
    L3_2 = A0_2.current_hero
    L4_2 = L3_2
    L3_2 = L3_2.deactivate
    L3_2(L4_2)
  end
  A0_2.current_hero = A1_2
  L3_2 = A0_2.current_hero
  if L3_2 then
    L3_2 = A0_2.current_hero
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.scroll_to_center_hero
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L24_1.on_select_hero = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = L18_1
    L1_3 = A0_2.current_hero
    L1_3 = L1_3.hero_id
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.skin
    if L1_3 then
      L1_3 = L0_1.hero_deal_packs
      L1_3 = L1_3.by_donate_id
      L2_3 = A1_2
      L1_3 = L1_3[L2_3]
      L2_3 = A0_2.pack_id_to_slot
      L3_3 = L1_3.id
      L2_3 = L2_3[L3_3]
      L3_3 = "show_skin_"
      L4_3 = L2_3
      L3_3 = L3_3 .. L4_3
      L4_3 = L0_1.skins
      L4_3 = L4_3.by_id
      L5_3 = L0_3.skin
      L4_3 = L4_3[L5_3]
      A0_2[L3_3] = L4_3
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.set_skin_pick
      L5_3 = L1_3
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_double_pack_bnt
      L3_3(L4_3)
      L3_3 = L3_1.instance
      L5_3 = L3_3
      L4_3 = L3_3.get_user_profile_data
      L6_3 = "hero_deal_info"
      L4_3 = L4_3(L5_3, L6_3)
      if not L4_3 then
        L4_3 = {}
      end
      L5_3 = L4_3.choosed_skins
      if not L5_3 then
        L5_3 = {}
      end
      L6_3 = nil
      L7_3 = ipairs
      L8_3 = L5_3
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = L11_3.hero_id
        L13_3 = A0_2.current_hero
        L13_3 = L13_3.hero_id
        if L12_3 == L13_3 then
          L6_3 = L11_3.skins
          break
        end
      end
      if not L6_3 then
        L7_3 = {}
        L6_3 = L7_3
        L7_3 = table
        L7_3 = L7_3.insert
        L8_3 = L5_3
        L9_3 = {}
        L10_3 = A0_2.current_hero
        L10_3 = L10_3.hero_id
        L9_3.hero_id = L10_3
        L9_3.skins = L6_3
        L7_3(L8_3, L9_3)
      end
      L7_3 = ipairs
      L8_3 = L6_3
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = L11_3.idx
        if L12_3 == L2_3 then
          L12_3 = L0_3.skin
          L11_3.skin_id = L12_3
          L13_3 = L3_3
          L12_3 = L3_3.set_user_profile_data
          L14_3 = "hero_deal_info"
          L15_3 = L4_3
          L12_3(L13_3, L14_3, L15_3)
          return
        end
      end
      L7_3 = table
      L7_3 = L7_3.insert
      L8_3 = L6_3
      L9_3 = {}
      L9_3.idx = L2_3
      L10_3 = L0_3.skin
      L9_3.skin_id = L10_3
      L7_3(L8_3, L9_3)
      L4_3.choosed_skins = L5_3
      L8_3 = L3_3
      L7_3 = L3_3.set_user_profile_data
      L9_3 = "hero_deal_info"
      L10_3 = L4_3
      L7_3(L8_3, L9_3, L10_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L24_1.open_skin_picker = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.show_skin_1
    if L2_2 then
      L2_2 = A0_2.show_skin_2
      if L2_2 then
        goto lbl_17
      end
    end
  end
  L2_2 = A0_2.tags_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_deal.wnd.need_choose_skins"]
  L2_2(L3_2, L4_2, L5_2)
  do return end
  ::lbl_17::
  L2_2 = A0_2.pack_ids
  L2_2 = L2_2[3]
  if not L2_2 then
    L2_2 = A0_2.pack_ids
    L3_2 = A0_2.pack_ids
    L3_2 = #L3_2
    L2_2 = L2_2[L3_2]
  end
  L4_2 = A0_2
  L3_2 = A0_2.on_purchase_click
  L5_2 = L2_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "main_hero"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.show_skin_1
  L8_2 = A0_2.show_skin_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L24_1.on_buy_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = "show_skin_"
  L4_2 = A2_2
  L3_2 = L3_2 .. L4_2
  L3_2 = A0_2[L3_2]
  if not L3_2 then
    return
  end
  L4_2 = L0_1.skin_unlocks
  L4_2 = L4_2.by_id
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L12_1.currency
  L5_2 = L5_2._tostring
  L6_2 = L4_2.currency
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["hero_deal.wnd.had_skin_info"]
  L9_2 = TRSTR
  L10_2 = "icon_"
  L11_2 = L5_2
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L7_2.currency = L9_2
  L9_2 = L4_2.price
  L7_2.count = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.tags_popup
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L24_1.show_old_skin_popup = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if A1_2 then
    L3_2 = A1_2.btn
    if L3_2 then
      L3_2 = A0_2.units_list_scroll
      if L3_2 then
        goto lbl_10
      end
    end
  end
  do return end
  ::lbl_10::
  L3_2 = A0_2.units_list_scroll
  L4_2 = L3_2.size
  L4_2 = L4_2.height
  L5_2 = L3_2.canvasSize
  L5_2 = L5_2.height
  L6_2 = A1_2.btn
  L6_2 = L6_2.position
  L6_2 = L6_2.top
  L7_2 = A1_2.btn
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L8_2 = L4_2 - L7_2
  L8_2 = L8_2 / 2
  L8_2 = L6_2 - L8_2
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 0
  L11_2 = L5_2 - L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = 0
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = L8_2
  L14_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  A0_2.target_scroll = L10_2
  if A2_2 then
    L10_2 = A0_2.target_scroll
    L3_2.scroll = L10_2
    return
  end
  L10_2 = A0_2.target_scroll
  L11_2 = L3_2.scroll
  L10_2 = L10_2 - L11_2
  L11_2 = 1
  if L10_2 < 0 then
    L11_2 = -1
    L10_2 = -1 * L10_2
  end
  L12_2 = A0_2._animate_scroll_thread
  if not L12_2 then
    L12_2 = Sandbox
    L12_2 = L12_2.LuaThread
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.units_list_scroll
      L0_3.manualScroll = false
      while true do
        L0_3 = L10_2
        if not (5 < L0_3) then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3 = L0_3()
        L1_3 = L3_2.scroll
        L2_3 = L10_2
        L2_3 = L2_3 * L0_3
        L3_3 = L11_2
        L2_3 = L2_3 * L3_3
        L2_3 = L2_3 * 8
        L1_3 = L1_3 + L2_3
        L3_2.scroll = L1_3
        L1_3 = A0_2.target_scroll
        L2_3 = L3_2.scroll
        L1_3 = L1_3 - L2_3
        L2_3 = L11_2
        L1_3 = L1_3 * L2_3
        L10_2 = L1_3
      end
      L0_3 = A0_2.target_scroll
      L3_2.scroll = L0_3
      L0_3 = A0_2.units_list_scroll
      L0_3.manualScroll = true
      A0_2._animate_scroll_thread = nil
    end
    
    L12_2 = L12_2(L13_2)
    A0_2._animate_scroll_thread = L12_2
  end
end

L24_1.scroll_to_center_hero = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2.process_event
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.name
  if L2_2 == "hero_accepted" then
    L2_2 = A1_2.hero_id
    L3_2 = A0_2.current_hero
    L3_2 = L3_2.hero_id
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_hero_state
      L2_2(L3_2)
  end
  else
    L2_2 = A1_2.name
    if L2_2 == "skin_accepted" then
      L3_2 = A0_2
      L2_2 = A0_2.update_skin_state
      L2_2(L3_2)
    end
  end
end

L24_1.process_event = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = 1
  L2_2 = 2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pack_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.pack_ids
    L6_2 = L6_2[L4_2]
    L7_2 = L0_1.hero_deal_packs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = "show_skin_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L8_2 = A0_2[L8_2]
    L10_2 = A0_2
    L9_2 = A0_2.update_pack_type_skin
    L11_2 = L7_2.donate_id
    L12_2 = L8_2
    L13_2 = L5_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L1_2 = A0_2.current_hero
  L1_2 = L1_2.hero_id
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.dump
    L3_2 = L3_2(L4_2)
    L4_2 = L0_1
    L5_2 = L4_2
    L4_2 = L4_2.find_default_skin
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2.id
    L3_2.active_skin = L4_2
    L4_2 = L15_1.fill_layout
    L5_2 = A0_2.current_hero
    L5_2 = L5_2.btn
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L24_1.update_hero_state = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.current_hero
  L1_2 = L1_2.hero_id
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = 1
  L4_2 = 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "pack_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "old_skin"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = "show_skin_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L9_2 = A0_2[L9_2]
    if L9_2 then
      L11_2 = L2_2
      L10_2 = L2_2.get_skins
      L10_2 = L10_2(L11_2)
      L11_2 = A0_2.hero_skins
      L12_2 = L10_2 or L12_2
      if not L10_2 then
        L12_2 = {}
      end
      L11_2[L1_2] = L12_2
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.id
        L17_2 = L9_2.id
        if L16_2 == L17_2 then
          L8_2.visible = true
          L17_2 = L8_2
          L16_2 = L8_2.getChildCount
          L16_2 = L16_2(L17_2)
          L17_2 = {}
          L18_2 = 1
          L19_2 = L16_2
          L20_2 = 1
          for L21_2 = L18_2, L19_2, L20_2 do
            L22_2 = table
            L22_2 = L22_2.insert
            L23_2 = L17_2
            L25_2 = L8_2
            L24_2 = L8_2.getChildAt
            L26_2 = L21_2 - 1
            L24_2, L25_2, L26_2 = L24_2(L25_2, L26_2)
            L22_2(L23_2, L24_2, L25_2, L26_2)
          end
          L18_2 = L6_1.center_widgets_in_container_h
          L19_2 = L8_2
          L20_2 = L17_2
          L21_2 = 2
          L22_2 = nil
          L18_2(L19_2, L20_2, L21_2, L22_2)
          break
        end
      end
    end
  end
end

L24_1.update_skin_state = L25_1
return L24_1
