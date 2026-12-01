local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tab_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.collection.collection_tab"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.collection.top_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.collection.shop_tab"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.collection.sale_tab"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.legend_offer_tab"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.icon"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.rewards_fill"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.commands"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.season_battle.reward_popup"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "client.utils"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.modal_base"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L19_1
L20_1 = L20_1(L21_1)
L20_1.name = "collection_modal"

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collection"
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/collection/collection_window.layout"
  L2_2 = {}
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.collection = L3_2
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.top = L3_2
  L3_2 = L6_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.shop = L3_2
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.sale = L3_2
  A0_2.tabs = L2_2
  L2_2 = L9_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_collection_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_1.collection_seasons
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = L4_2.legend_offer_rewards
    if L5_2 then
      L5_2 = L4_2.legend_offer_rewards
      L5_2 = L5_2[1]
      if L5_2 then
        L5_2 = A0_2.tabs
        L6_2 = L8_1
        L7_2 = A0_2
        L8_2 = "ui/collection/legend_hero_offer_tab.layout"
        L9_2 = "collection"
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L5_2.legend_offer = L6_2
      end
    end
  end
  A0_2._time = 0
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = "collection"
  end
  A0_2.active_tab_name = L4_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.tabs
  L2_2 = A0_2.active_tab_name
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    A0_2.active_tab_name = "collection"
  end
  L1_2 = L17_1
  L2_2 = A0_2.root
  L3_2 = "collection"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L1_2 = L10_1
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
  A0_2.popup = L1_2
  L1_2 = L1_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.active_tab_name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2(L2_2)
  L1_2 = L9_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_collection_season
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_1.collection_seasons
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    A0_2._season = L3_2
    L3_2 = L9_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.set_user_profile_data
    L5_2 = "last_collection_season"
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.fill_trophy_road
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.align_tabs
    L3_2(L4_2)
  end
end

L20_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._season
  L1_2 = L1_2.legend_offer_rewards
  if L1_2 then
    L1_2 = A0_2._season
    L1_2 = L1_2.legend_offer_rewards
    L1_2 = L1_2[1]
    if L1_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "timer_panel"
      L1_2 = L1_2(L2_2, L3_2)
      L3_2 = L1_2
      L2_2 = L1_2.findWidget
      L4_2 = "timer"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "tabs_panel"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "goto_legend_offer"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = true
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = L1_2.size
      L6_2 = L6_2.width
      L6_2 = L6_2 - 20
      L7_2 = L1_2.size
      L7_2 = L7_2.height
      L5_2 = L5_2(L6_2, L7_2)
      L1_2.size = L5_2
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = L2_2.size
      L6_2 = L6_2.width
      L6_2 = L6_2 - 20
      L7_2 = L2_2.size
      L7_2 = L7_2.height
      L5_2 = L5_2(L6_2, L7_2)
      L2_2.size = L5_2
      L5_2 = L3_2.size
      L5_2 = L5_2.width
      L6_2 = MyGUI
      L6_2 = L6_2.IntSize
      L7_2 = L5_2
      L8_2 = L1_2.size
      L8_2 = L8_2.height
      L6_2 = L6_2(L7_2, L8_2)
      L3_2.size = L6_2
      L6_2 = MyGUI
      L6_2 = L6_2.IntPoint
      L7_2 = L3_2.position
      L7_2 = L7_2.left
      L7_2 = L7_2 - 20
      L8_2 = L3_2.position
      L8_2 = L8_2.top
      L6_2 = L6_2(L7_2, L8_2)
      L3_2.position = L6_2
      L7_2 = L3_2
      L6_2 = L3_2.getChildCount
      L6_2 = L6_2(L7_2)
      L7_2 = L4_2.size
      L7_2 = L7_2.width
      L7_2 = L5_2 - L7_2
      L8_2 = L6_2 - 1
      L7_2 = L7_2 / L8_2
      L8_2 = L4_2.size
      L8_2 = L8_2.width
      L9_2 = 2
      L10_2 = L6_2
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L14_2 = L3_2
        L13_2 = L3_2.getChildAt
        L15_2 = L12_2 - 1
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = MyGUI
        L14_2 = L14_2.IntPoint
        L15_2 = L8_2
        L16_2 = L13_2.position
        L16_2 = L16_2.top
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.position = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L7_2
        L16_2 = L13_2.size
        L16_2 = L16_2.height
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.size = L14_2
        L8_2 = L8_2 + L7_2
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L20_1.align_tabs = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.on_show_modal
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.on_show_modal
      L2_2(L3_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
end

L20_1.on_show_modal = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.get_current_tab
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "window_content"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "trophy"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2.name
    if L4_2 ~= "sale" then
      L4_2 = L1_2.name
      if L4_2 ~= "legend_hero_offer_tab" then
        L4_2 = {}
        L5_2 = 5
        L6_2 = 106
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        L2_2.position = L4_2
        L4_2 = {}
        L5_2 = 475
        L6_2 = 211
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        L2_2.size = L4_2
        L3_2.visible = true
        L5_2 = A0_2
        L4_2 = A0_2.update_trophy_road
        L4_2(L5_2)
    end
    else
      L4_2 = {}
      L5_2 = 5
      L6_2 = 30
      L4_2[1] = L5_2
      L4_2[2] = L6_2
      L2_2.position = L4_2
      L4_2 = {}
      L5_2 = 475
      L6_2 = 287
      L4_2[1] = L5_2
      L4_2[2] = L6_2
      L2_2.size = L4_2
      L3_2.visible = false
    end
  end
end

L20_1.update_content = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
end

L20_1.on_tab_change = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2(L3_2)
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.get_current_tab
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L2_2.update
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.update
        L5_2 = A1_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L20_1.update = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.create_trophy_road
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_trophy_road
  L1_2(L2_2)
end

L20_1.fill_trophy_road = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/collection/trophy_bg_"
  L5_2 = A0_2._season
  L5_2 = L5_2.trophy_reskin
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/collection/icon_collection_pass_"
  L5_2 = A0_2._season
  L5_2 = L5_2.pass_reskin
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.name = "/images/animations/legend_item_back.nxa"
  L2_2.scale = 0.4
  L2_2.need_pulse = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_animation"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.object = nil
  L4_2 = L20_1.add_anim
  L5_2 = L1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

L20_1.create_trophy_road = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L9_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L4_2 = L2_2
  L3_2 = L2_2.get_progress_for_next_reward
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if 0 < L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "title"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["collection.trophy_counter_title"]
    L6_2.count = L3_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "title"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["collection.trophy_final_title"]
    L4_2.caption = L5_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.has_all_passes
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.changeWidgetSkin
    L7_2 = "nx_common_green_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2["collection.rewards"]
    L4_2.caption = L5_2
  else
    L6_2 = L2_2
    L5_2 = L2_2.has_donate_pass
    L7_2 = L1_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2["subscribe.upgrade"]
      L4_2.caption = L5_2
    else
      L6_2 = L4_2
      L5_2 = L4_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2.ACTIVATE
      L4_2.caption = L5_2
    end
  end
  L5_2 = L12_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = require
    L1_3 = "window.choose_pass.choose_collection_pass_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_tropy_road_icons
  L5_2(L6_2)
end

L20_1.update_trophy_road = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L9_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L9_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.collection
  L4_2 = L2_2
  L3_2 = L2_2.get_max_trophy_progress
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = nil
  L7_2 = L2_2
  L6_2 = L2_2.get_trophy_rewards
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = #L6_2
    if L7_2 ~= 0 then
      goto lbl_21
    end
  end
  do return end
  ::lbl_21::
  L7_2 = pairs
  L8_2 = L6_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = {}
    L13_2 = L11_2.id
    L12_2.item_id = L13_2
    L13_2 = L3_1.extra_reward_type
    L13_2 = L13_2._tostring
    L14_2 = L11_2.reward_type
    L13_2 = L13_2[L14_2]
    L12_2.type = L13_2
    L13_2 = L11_2.reward_type
    L12_2.reward_type = L13_2
    L13_2 = L11_2.reward_id
    L12_2.id = L13_2
    L13_2 = L11_2.reward_amount
    L12_2.amount = L13_2
    L13_2 = L11_2.reward_variants
    L12_2.variants = L13_2
    L13_2 = L11_2.reward_tag
    L12_2.tag = L13_2
    L13_2 = L11_2.is_donate
    L12_2.is_donate = L13_2
    L13_2 = L11_2.progress_target
    L12_2.progress = L13_2
    L13_2 = L11_2.progress_target
    if L13_2 == L3_2 then
      L13_2 = L11_2.is_donate
      if L13_2 then
        L5_2 = L12_2
    end
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "trophy_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = 330
  L9_2 = 30
  L10_2 = #L4_2
  L10_2 = L10_2 * L9_2
  L10_2 = L8_2 - L10_2
  L11_2 = L10_2 / L3_2
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L4_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.progress
    L18_2 = L18_2 * L11_2
    L18_2 = L12_2 + L18_2
    L19_2 = L17_2.progress
    if L19_2 == L3_2 then
      L19_2 = 4
      if L19_2 then
        goto lbl_89
      end
    end
    L19_2 = 0
    ::lbl_89::
    L18_2 = L18_2 + L19_2
    L20_2 = A0_2
    L19_2 = A0_2.fill_trophy_reward
    L21_2 = L7_2
    L22_2 = L17_2
    L23_2 = {}
    L24_2 = L18_2
    L25_2 = 0
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L19_2(L20_2, L21_2, L22_2, L23_2)
    L19_2 = L9_2 / 2
    L19_2 = L18_2 + L19_2
    L20_2 = L17_2.progress
    if L20_2 == L3_2 then
      L20_2 = L9_2 / 2
      if L20_2 then
        goto lbl_107
      end
    end
    L20_2 = 0
    ::lbl_107::
    L19_2 = L19_2 + L20_2
    L17_2.x_coord = L19_2
    L12_2 = L12_2 + L9_2
  end
  L14_2 = A0_2
  L13_2 = A0_2.fill_trophy_reward
  L15_2 = L7_2
  L16_2 = L5_2
  L17_2 = {}
  L18_2 = #L4_2
  L18_2 = L18_2 * L9_2
  L19_2 = L5_2.progress
  L19_2 = L19_2 * L11_2
  L18_2 = L18_2 + L19_2
  L18_2 = L18_2 + 4
  L19_2 = 0
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = A0_2
  L13_2 = A0_2.fill_progress
  L15_2 = L4_2
  L16_2 = L3_2
  L13_2(L14_2, L15_2, L16_2)
end

L20_1.fill_tropy_road_icons = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L9_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.collection
  L6_2 = {}
  L6_2.is_small = true
  L6_2.no_text = true
  L7_2 = A2_2.is_donate
  L6_2.is_donate = L7_2
  L7_2 = A0_2._season
  L7_2 = L7_2.pass_reskin
  L6_2.reskin = L7_2
  L7_2 = A0_2._season
  L7_2 = L7_2.card_reskin
  L6_2.card_reskin = L7_2
  L7_2 = A0_2._season
  L7_2 = L7_2.chest_reskin
  L6_2.chest_reskin = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_taken
  L9_2 = A2_2.item_id
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.disabled = L7_2
  L7_2 = {}
  L7_2.name = "/images/animations/legend_item_back.nxa"
  L7_2.scale = 0.34
  L9_2 = L5_2
  L8_2 = L5_2.is_trophy_reward_avail
  L10_2 = A2_2.item_id
  L11_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.need_pulse = L8_2
  L8_2 = L15_1.fill_collection_reward
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L8_2.position = A3_2
    L9_2 = A2_2.is_donate
    L9_2 = A2_2.is_donate
    if L9_2 then
      L10_2 = L5_2
      L9_2 = L5_2.is_trophy_reward_avail
      L11_2 = A2_2.item_id
      L12_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L9_2 = not L9_2 or L9_2
    end
    L7_2.no_bliss = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "reward_container"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "reward_animation"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.object = nil
    L11_2 = L20_1.add_anim
    L12_2 = L9_2
    L13_2 = L7_2
    L11_2(L12_2, L13_2)
    L11_2 = L12_1.setup_button_click
    L13_2 = L8_2
    L12_2 = L8_2.findWidget
    L14_2 = "reward"
    L12_2 = L12_2(L13_2, L14_2)
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.trophy_reward_click
      L2_3 = L8_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "reward"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L20_1.fill_trophy_reward = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = 330
  L4_2 = 100
  L5_2 = L3_2 / L4_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L9_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L9_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.collection
  L9_2 = L8_2.state
  L9_2 = L9_2.progress
  L6_2.progressRange = L4_2
  if L9_2 == 0 then
    L6_2.progressPosition = 0
  elseif A2_2 <= L9_2 then
    L6_2.progressPosition = 100
  else
    L10_2 = nil
    L11_2 = ipairs
    L12_2 = A1_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.progress
      if L9_2 <= L16_2 then
        if L10_2 then
          L16_2 = L10_2.x_coord
          if L16_2 then
            goto lbl_39
          end
        end
        L16_2 = 0
        ::lbl_39::
        if L10_2 then
          L17_2 = L10_2.progress
          if L17_2 then
            goto lbl_45
          end
        end
        L17_2 = 0
        ::lbl_45::
        L18_2 = L15_2.progress
        L18_2 = L18_2 - L17_2
        L19_2 = L15_2.x_coord
        L19_2 = L19_2 - L16_2
        L19_2 = L19_2 / L5_2
        L20_2 = L19_2 / L18_2
        L21_2 = L9_2 - L17_2
        L21_2 = L20_2 * L21_2
        L22_2 = L16_2 / L5_2
        L22_2 = L22_2 + L21_2
        L6_2.progressPosition = L22_2
        break
      else
        L10_2 = L15_2
      end
    end
  end
end

L20_1.fill_progress = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L9_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L9_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.collection
  L6_2 = L4_2
  L5_2 = L4_2.is_trophy_reward_avail
  L7_2 = A2_2.item_id
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = L16_1.collection_take_trophy_reward
    L6_2 = {}
    L7_2 = A2_2.item_id
    L6_2.reward_id = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L9_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = {}
      L7_2.mechanics = "collection_road"
      L8_2 = L9_1.instance
      L10_2 = L4_2
      L9_2 = L4_2.get_trophy_reward
      L11_2 = L3_2
      L12_2 = A2_2.item_id
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = {}
      L10_2.mechanics = "collection_road"
      L11_2 = L8_2.model
      L11_2 = L11_2.user
      L12_2 = L11_2
      L11_2 = L11_2.get_vip_level
      L11_2 = L11_2(L12_2)
      L10_2.k3 = L11_2
      L11_2 = L9_2.reward_type
      L12_2 = L3_1.extra_reward_type
      L12_2 = L12_2.none
      if L11_2 == L12_2 then
        L11_2 = L9_2.reward_tag
        if L11_2 ~= "" then
          L11_2 = L8_2.model
          L11_2 = L11_2.user
          L11_2 = L11_2.pvp_arena
          L12_2 = L11_2
          L11_2 = L11_2.get_current_league_level
          L14_2 = L8_2
          L13_2 = L8_2.server_time
          L13_2, L14_2, L15_2, L16_2, L17_2 = L13_2(L14_2)
          L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
          L13_2 = L9_2.reward_tag
          L10_2.k1 = L13_2
          L10_2.k2 = L12_2
          L7_2.chest = L12_2
          L13_2 = L9_2.reward_tag
          if L13_2 == "collection_chest" then
            L14_2 = A0_2
            L13_2 = A0_2.show_collection_chest_open
            L15_2 = A1_2
            L16_2 = L6_2
            L17_2 = L5_2
            L13_2(L14_2, L15_2, L16_2, L17_2)
          else
            L14_2 = A0_2
            L13_2 = A0_2.show_chest_open
            L15_2 = A1_2
            L16_2 = L6_2
            L17_2 = L5_2
            L13_2(L14_2, L15_2, L16_2, L17_2)
          end
      end
      else
        L11_2 = L5_2.chests
        L11_2 = L11_2[1]
        if L11_2 then
          L11_2 = L5_2.chests
          L11_2 = L11_2[1]
          L12_2 = L11_2.type
          L10_2.k1 = L12_2
          L12_2 = L11_2.type
          L7_2.chest = L12_2
          L13_2 = A0_2
          L12_2 = A0_2.show_chest_open
          L14_2 = A1_2
          L15_2 = L6_2
          L16_2 = L5_2
          L12_2(L13_2, L14_2, L15_2, L16_2)
        else
          L11_2 = L9_2.reward_type
          L12_2 = L3_1.extra_reward_type
          L12_2 = L12_2.rune_rnd
          if L11_2 == L12_2 then
            L11_2 = L5_2.drop_rune_rnd
            if L11_2 then
              L11_2 = L5_2.drop_rune_rnd
              L11_2 = #L11_2
              if 0 < L11_2 then
                L11_2 = require
                L12_2 = "window.rune.random_rune_modal"
                L11_2 = L11_2(L12_2)
                L12_2 = L11_2
                L13_2 = L5_2.drop_rune_rnd
                L14_2 = L6_2
                L12_2 = L12_2(L13_2, L14_2)
                L14_2 = L12_2
                L13_2 = L12_2.show
                L13_2(L14_2)
              end
            end
          else
            L11_2 = L12_1.drop_rewards
            L12_2 = A1_2
            L13_2 = L6_2
            L11_2(L12_2, L13_2)
          end
        end
      end
      L11_2 = L18_1.stat_rewards
      L12_2 = L5_2.rewards
      L13_2 = L10_2
      L14_2 = L7_2
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = A0_2
      L11_2 = A0_2.update_trophy_road
      L11_2(L12_2)
    end
  else
    L5_2 = A2_2.is_donate
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.has_donate_pass
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L5_2 = require
        L6_2 = "window.choose_pass.choose_collection_pass_modal"
        L5_2 = L5_2(L6_2)
        L5_2 = L5_2()
        L7_2 = L5_2
        L6_2 = L5_2.show
        L6_2(L7_2)
    end
    else
      L5_2 = A2_2.progress
      L6_2 = L4_2.state
      L6_2 = L6_2.progress
      L5_2 = L5_2 - L6_2
      L6_2 = nil
      if 0 < L5_2 then
        L7_2 = L0_1.format
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["collection.trophy_counter_hint"]
        L8_2.count = L5_2
        L8_2[1] = L9_2
        L7_2 = L7_2(L8_2)
        L6_2 = L7_2
      end
      L7_2 = A0_2.sb_popup
      L8_2 = L7_2
      L7_2 = L7_2.update_info
      L9_2 = L15_1.get_collection_reward_info
      L10_2 = A2_2
      L11_2 = L6_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2, L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L7_2 = A0_2.sb_popup
      L7_2 = L7_2.root
      L8_2 = L7_2
      L7_2 = L7_2.show_on_widget
      L9_2 = A1_2
      L7_2(L8_2, L9_2)
    end
  end
end

L20_1.trophy_reward_click = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L20_1.show_chest_open = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.collection.collection_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L20_1.show_collection_chest_open = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L9_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  if L3_2 and 0 < L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L11_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L20_1.check_action = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L20_1.update_dots = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.process_events
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.process_events
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_dots
  L3_2(L4_2)
end

L20_1.process_events = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = A1_2.need_pulse
  if L3_2 then
    L3_2 = L14_1.pulse_widget
    L4_2 = L2_2
    L5_2 = nil
    L6_2 = 1.1
    L7_2 = 2
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L3_2 = A1_2.no_bliss
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.findWidget
    L5_2 = "reward_animation"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.inheritsPick = true
    L4_2 = Sandbox
    L4_2 = L4_2.ContainerBlend
    L4_2 = L4_2()
    L6_2 = L4_2
    L5_2 = L4_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L6_2 = L3_2.width
    L7_2 = L3_2.height
    L8_2 = Sandbox
    L8_2 = L8_2.Vector2f
    L9_2 = L6_2 * 0.5
    L10_2 = L7_2 * 0.5
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.Translate = L8_2
    L8_2 = L13_1.load_skeleton_animation
    L9_2 = {}
    L10_2 = A1_2.name
    L9_2.skelet = L10_2
    L10_2 = A1_2.scale
    L9_2.scale = L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2.Thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    L11_2 = L8_2.controller
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.controller
    L10_2 = L9_2
    L9_2 = L9_2.StartAnimation
    L11_2 = "Loop"
    L12_2 = true
    L9_2(L10_2, L11_2, L12_2)
    L3_2.object = L4_2
    L10_2 = L4_2
    L9_2 = L4_2.AddObject
    L11_2 = L8_2.container
    L9_2(L10_2, L11_2)
  end
end

L20_1.add_anim = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L10_1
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
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1.show_error_msg = L21_1
return L20_1
