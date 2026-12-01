local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.iap"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "ui.tab_page_base"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)
L12_1.name = "cyber_shop"
L13_1 = "cyber"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/cyber/shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._packs = L2_2
  L2_2 = {}
  A0_2._packs_wigets = L2_2
end

L12_1._init = L14_1

function L14_1(A0_2, ...)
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
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2._season
  A0_2.season = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.popup
  A0_2.popup = L1_2
  L1_2 = A0_2.season
  L1_2 = L1_2.reskin
  if not L1_2 then
    L1_2 = ""
  end
  A0_2.reskin = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L13_1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = L1_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.cyber
    L2_2 = L1_2
    L1_2 = L1_2.video_chips_ready
    return L1_2(L2_2)
  else
    L1_2 = false
    return L1_2
  end
end

L12_1.get_need_notification = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L13_1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.fill_video
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.fill_pass
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_gems_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_packs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_packs
  L1_2(L2_2)
end

L12_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L13_1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.fill_video
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.fill_pass
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_gems_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_packs
  L1_2(L2_2)
end

L12_1.update_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "video_ad"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = true
  L2_2.visible = false
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.cyber
  L5_2 = A0_2.season
  L5_2 = L5_2.pass_reskin
  if not L5_2 then
    L5_2 = ""
  end
  L6_2 = A0_2.season
  L6_2 = L6_2.pass_reskin
  if L6_2 then
    L6_2 = "_"
    L7_2 = A0_2.season
    L7_2 = L7_2.pass_reskin
    L6_2 = L6_2 .. L7_2
    if L6_2 then
      goto lbl_33
    end
  end
  L6_2 = ""
  ::lbl_33::
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "pass_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1.get_cyber_reskin_image
  L9_2 = "icon_cyber_pass"
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "title"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L9_2 = "cyber.pass_name"
  L10_2 = L6_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "activate"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.has_donate_pass
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.changeWidgetSkin
    L10_2 = "nx_common_green_button"
    L8_2(L9_2, L10_2)
    L8_2 = TRSTR
    L8_2 = L8_2["collection.rewards"]
    L7_2.caption = L8_2
  else
    L9_2 = L7_2
    L8_2 = L7_2.changeWidgetSkin
    L10_2 = "nx_common_gold_button"
    L8_2(L9_2, L10_2)
    L8_2 = TRSTR
    L8_2 = L8_2.ACTIVATE
    L7_2.caption = L8_2
  end
  L8_2 = L3_1.setup_button_click
  L9_2 = L7_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L3_1.setup_button_click
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass"
  L9_2 = L9_2(L10_2, L11_2)
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
end

L12_1.fill_pass = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_modal
  L1_2(L2_2)
end

L12_1.pass_click = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "video_ad"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = false
  L2_2.visible = true
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.cyber
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/cyber/cyber_item.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "video_chip_icon"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L9_2(L10_2, L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L5_2 = L5_2[1]
  L5_2.inheritsPick = true
  L6_2 = L9_1.fill_random_cyber_chip
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = {}
  L10_2 = A0_2.reskin
  L9_2.reskin = L10_2
  L9_2.size = 47
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "video_info_top_1"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "video_info_top_2"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "video_info_top_img"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["cyber.video_card_1"]
  L10_2.count = 1
  L13_2 = L4_2
  L12_2 = L4_2.get_def_video_views_count
  L12_2 = L12_2(L13_2)
  L10_2.view = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L6_2.caption = L9_2
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["cyber.video_card_2"]
  L10_2.count = 1
  L13_2 = L4_2
  L12_2 = L4_2.get_def_video_views_count
  L12_2 = L12_2(L13_2)
  L10_2.view = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L7_2.caption = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.findWidget
  L11_2 = "video_card_lb"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.reskin
  if L10_2 then
    L10_2 = A0_2.reskin
    if L10_2 ~= "" then
      L10_2 = "_"
      L11_2 = A0_2.reskin
      L10_2 = L10_2 .. L11_2
      if L10_2 then
        goto lbl_88
      end
    end
  end
  L10_2 = ""
  ::lbl_88::
  L11_2 = TRSTR
  L12_2 = "cyber.video_card.title"
  L13_2 = L10_2
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L9_2.caption = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.LayoutManager
  L11_2 = L11_2.getInstancePtr
  L11_2 = L11_2()
  L12_2 = L11_2
  L11_2 = L11_2.loadLayout
  L13_2 = "ui/cyber/cyber_item_mini.layout"
  L14_2 = ""
  L15_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L11_2 = L11_2[1]
  L12_2 = L9_1.fill_random_cyber_chip
  L13_2 = L11_2
  L14_2 = {}
  L15_2 = {}
  L16_2 = A0_2.reskin
  L15_2.reskin = L16_2
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = L3_1.set_icon_between_text
  L13_2 = L6_2
  L14_2 = L7_2
  L15_2 = L8_2
  L16_2 = 98
  L12_2(L13_2, L14_2, L15_2, L16_2)
  L12_2 = L3_1.setup_button_click
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "video_ad"
  L13_2 = L13_2(L14_2, L15_2)
  
  function L14_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "video_chip_icon"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = TRSTR
    L4_3 = "cyber.video_cards.hint"
    L5_3 = L10_2
    L4_3 = L4_3 .. L5_3
    L3_3 = L3_3[L4_3]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "ad_view_ad"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "open_video"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L1_1.instance
  L15_2 = L14_2
  L14_2 = L14_2.has_ads_subsription
  L14_2 = L14_2(L15_2)
  L16_2 = L4_2
  L15_2 = L4_2.video_chips_ready
  L15_2 = L15_2(L16_2)
  if L15_2 then
    L12_2.visible = false
    if not L14_2 then
      L13_2.visible = true
      L15_2 = L3_1.setup_button_click
      L16_2 = L13_2
      
      function L17_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_video_cards
        L0_3(L1_3)
      end
      
      L15_2(L16_2, L17_2)
    end
  else
    L12_2.visible = true
    L13_2.visible = false
    L15_2 = L1_1.instance
    L15_2 = L15_2.model
    L15_2 = L15_2.video_ad
    L16_2 = L13_1
    L15_2 = L15_2[L16_2]
    L17_2 = L15_2
    L16_2 = L15_2.get_used_count
    L18_2 = L3_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L15_2.def
    L17_2 = L17_2.count
    if L16_2 < L17_2 then
      A0_2.video_timer = nil
      L18_2 = nil
      if L14_2 then
        L19_2 = L0_1.format
        L20_2 = {}
        L21_2 = "#{icon_camera}"
        L22_2 = " "
        L23_2 = TRSTR
        L23_2 = L23_2["month_bonus_chest.get"]
        L21_2 = L21_2 .. L22_2 .. L23_2
        L20_2[1] = L21_2
        L19_2 = L19_2(L20_2)
        L18_2 = L19_2
      else
        L19_2 = L0_1.format
        L20_2 = {}
        L21_2 = TRSTR
        L21_2 = L21_2["video_ad.view"]
        L20_2[1] = L21_2
        L19_2 = L19_2(L20_2)
        L18_2 = L19_2
      end
      L12_2.caption = L18_2
    else
      A0_2.video_timer = true
      L19_2 = A0_2
      L18_2 = A0_2.get_video_time
      L18_2 = L18_2(L19_2)
      L19_2 = L0_1.format
      L20_2 = {}
      L21_2 = "#{icon_camera}"
      L22_2 = " "
      L23_2 = L5_1.timediff_tostring
      L24_2 = L18_2
      L23_2 = L23_2(L24_2)
      L21_2 = L21_2 .. L22_2 .. L23_2
      L20_2[1] = L21_2
      L19_2 = L19_2(L20_2)
      L12_2.caption = L19_2
    end
    L18_2 = L1_1.instance
    L18_2 = L18_2.video_ad
    L19_2 = L18_2
    L18_2 = L18_2.is_available
    L20_2 = L13_1
    L18_2 = L18_2(L19_2, L20_2)
    if L18_2 then
      L12_2.stateSelected = true
      A0_2._need_check_video_available = false
    else
      L12_2.stateSelected = false
      L18_2 = L16_2 < L17_2
      A0_2._need_check_video_available = L18_2
    end
    L18_2 = L3_1.setup_button_click
    L19_2 = L12_2
    
    function L20_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.view_video
      L2_3 = L12_2
      L0_3(L1_3, L2_3)
      L0_3 = L14_2
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_video_cards
        L0_3(L1_3)
      end
    end
    
    L18_2(L19_2, L20_2)
  end
  L16_2 = L4_2
  L15_2 = L4_2.get_def_video_views_count
  L15_2 = L15_2(L16_2)
  L17_2 = L4_2
  L16_2 = L4_2.get_video_views_count
  L16_2 = L16_2(L17_2)
  L17_2 = 100
  L18_2 = L17_2 / L15_2
  L19_2 = A0_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "progress"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "progress_label"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L16_2
  L22_2 = "/"
  L23_2 = L15_2
  L21_2 = L21_2 .. L22_2 .. L23_2
  L20_2.caption = L21_2
  L19_2.progressRange = 100
  L21_2 = L16_2 * L18_2
  L19_2.progressPosition = L21_2
end

L12_1.fill_video = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.video_chips_ready
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L4_1.cyber_take_video_ad_chips
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = L1_2
    L4_2 = L1_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = {}
      L5_2.mechanics = "video_adv"
      L5_2.type = "cyber_item"
      L6_2 = L7_1.stat_rewards
      L7_2 = L3_2.rewards
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = require
      L7_2 = "window.cyber.chip_opening_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L3_2.rewards
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
    end
  end
end

L12_1.open_video_cards = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L13_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = L13_1
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = L13_1
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L2_2.model
    L4_2 = L4_2.video_ad
    L5_2 = L13_1
    L4_2 = L4_2[L5_2]
    L5_2 = L1_1.instance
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
      L13_2 = L5_1.timediff_tostring
      L14_2 = L9_2
      L13_2 = L13_2(L14_2)
      L11_2.time = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L8_2 = L10_2
    end
    L10_2 = A0_2
    L9_2 = A0_2.show_popup
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L12_1.view_video = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L12_1.on_show_modal = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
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

L12_1.update = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.video_ad_cyber_reward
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

L12_1.process_events = L14_1

function L14_1(A0_2)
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
  L7_2 = L5_1.timediff_tostring
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L1_2.caption = L3_2
end

L12_1.update_video_timer = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.video_ad
  L4_2 = L13_1
  L3_2 = L3_2[L4_2]
  L4_2 = L1_1.instance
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

L12_1.get_video_time = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gems_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.get_season_def
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_gems_price_def
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "gems_pack_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.get_cyber_reskin_image
  L8_2 = "pack_gems"
  L9_2 = L4_2.reskin
  if not L9_2 then
    L9_2 = ""
  end
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2.price
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "buy_by_gems"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.user
  L10_2 = L10_2.resources
  L10_2 = L10_2.gems
  if L8_2 <= L10_2 then
    L11_2 = "#ffffff"
    if L11_2 then
      goto lbl_46
    end
  end
  L11_2 = L7_1.colors
  L11_2 = L11_2.insufficient
  ::lbl_46::
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["alert.buy_sp_attemt.button_text"]
  L15_2 = L11_2
  L16_2 = L8_2
  L17_2 = "#ffffff"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2.price = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L9_2.caption = L12_2
  L12_2 = L4_2.card_reskin
  if L12_2 then
    L12_2 = "_"
    L13_2 = L4_2.card_reskin
    L12_2 = L12_2 .. L13_2
    if L12_2 then
      goto lbl_67
    end
  end
  L12_2 = ""
  ::lbl_67::
  L13_2 = MyGUI
  L13_2 = L13_2.LayoutManager
  L13_2 = L13_2.getInstancePtr
  L13_2 = L13_2()
  L14_2 = L13_2
  L13_2 = L13_2.loadLayout
  L15_2 = "ui/cyber/cyber_vip_icon.layout"
  L16_2 = ""
  L17_2 = L7_2
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = L13_2[1]
  L14_2 = L9_1.fill_random_cyber_chip
  L15_2 = L13_2
  L16_2 = {}
  L17_2 = L5_2.reward_amount
  L16_2.amount = L17_2
  L17_2 = {}
  L18_2 = A0_2.reskin
  L17_2.reskin = L18_2
  L17_2.symbol = ""
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L13_2
  L14_2 = L13_2.eventMouseButtonPressed
  
  function L16_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = TRSTR
    L2_3 = "cyber.chip_rnd.pack"
    L3_3 = L12_2
    L2_3 = L2_3 .. L3_3
    L1_3 = L1_3[L2_3]
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L14_2(L15_2, L16_2)
  L15_2 = L1_2
  L14_2 = L1_2.findWidget
  L16_2 = "item_name"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = TRSTR
  L16_2 = "cyber.gems_pack_name"
  L17_2 = L12_2
  L16_2 = L16_2 .. L17_2
  L15_2 = L15_2[L16_2]
  L14_2.caption = L15_2
end

L12_1.update_gems_block = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L2_1.cyber_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L8_1.donate_type
    L8_2 = L8_2.cyber_offer
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._packs
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

L12_1.fill_packs = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.cyber
  L3_2 = L1_2
  L2_2 = L1_2.get_season_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.card_reskin
  if L3_2 then
    L3_2 = "_"
    L4_2 = L2_2.card_reskin
    L3_2 = L3_2 .. L4_2
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = ""
  ::lbl_15::
  L4_2 = 1
  L5_2 = 2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "pack_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.destroyAllChilds
    L9_2(L10_2)
    if L8_2 then
      L9_2 = MyGUI
      L9_2 = L9_2.LayoutManager
      L9_2 = L9_2.getInstancePtr
      L9_2 = L9_2()
      L10_2 = L9_2
      L9_2 = L9_2.loadLayout
      L11_2 = "ui/cyber/pack_item.layout"
      L12_2 = ""
      L13_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L9_2[1]
      L11_2 = L9_2
      L10_2 = L9_2.findWidget
      L12_2 = "pack_icon"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L3_1.get_cyber_reskin_image
      L12_2 = "pack_"
      L13_2 = L7_2
      L12_2 = L12_2 .. L13_2
      L13_2 = L2_2.reskin
      if not L13_2 then
        L13_2 = ""
      end
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.image = L11_2
      L11_2 = A0_2._packs
      L11_2 = L11_2[L7_2]
      L13_2 = L9_2
      L12_2 = L9_2.findWidget
      L14_2 = "rewards_container"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = ipairs
      L14_2 = L11_2.rewards
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = MyGUI
        L18_2 = L18_2.LayoutManager
        L18_2 = L18_2.getInstancePtr
        L18_2 = L18_2()
        L19_2 = L18_2
        L18_2 = L18_2.loadLayout
        L20_2 = "ui/cyber/cyber_vip_icon.layout"
        L21_2 = ""
        L22_2 = L12_2
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L18_2 = L18_2[1]
        L19_2 = L9_1.fill_random_cyber_chip
        L20_2 = L18_2
        L21_2 = {}
        L22_2 = L17_2.amount
        L21_2.amount = L22_2
        L22_2 = {}
        L23_2 = A0_2.reskin
        L22_2.reskin = L23_2
        L22_2.symbol = ""
        L19_2(L20_2, L21_2, L22_2)
        L20_2 = L18_2
        L19_2 = L18_2.eventMouseButtonPressed
        
        function L21_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = TRSTR
          L2_3 = "cyber.chip_rnd.pack"
          L3_3 = L3_2
          L2_3 = L2_3 .. L3_3
          L1_3 = L1_3[L2_3]
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L19_2(L20_2, L21_2)
      end
      L13_2 = L2_1.donate
      L13_2 = L13_2.by_id
      L14_2 = L11_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = L10_1
      L15_2 = L14_2
      L14_2 = L14_2.get_localized_price
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L9_2
      L15_2 = L9_2.findWidget
      L17_2 = "pack_btn"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.caption = L14_2
      L17_2 = L9_2
      L16_2 = L9_2.findWidget
      L18_2 = "vip_text"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L0_1.format
      L18_2 = {}
      L19_2 = TRSTR
      L19_2 = L19_2["vip_shop.base_gems_format_short"]
      L20_2 = L11_1.int_to_string
      L21_2 = L13_2.vip_points
      L20_2 = L20_2(L21_2)
      L18_2.points = L20_2
      L18_2[1] = L19_2
      L17_2 = L17_2(L18_2)
      L16_2.caption = L17_2
      L17_2 = L3_1.setup_button_click
      L18_2 = L15_2
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.buy_pack
          L3_3 = L11_2
          L4_3 = L9_2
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
      
      L17_2(L18_2, L19_2)
      L18_2 = L9_2
      L17_2 = L9_2.findWidget
      L19_2 = "block_bg"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L17_2
      L17_2 = L17_2.eventMouseButtonPressed
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = TRSTR
        L2_3 = "cyber.pass.shop_hint"
        L3_3 = L3_2
        L2_3 = L2_3 .. L3_3
        L1_3 = L1_3[L2_3]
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
      
      L17_2(L18_2, L19_2)
      L17_2 = L1_1.instance
      L17_2 = L17_2.model
      L17_2 = L17_2.cyber_offers
      L18_2 = L11_2.id
      L17_2 = L17_2[L18_2]
      L19_2 = L17_2
      L18_2 = L17_2.get_available_count
      L18_2 = L18_2(L19_2)
      L19_2 = 0 < L18_2
      L15_2.stateSelected = L19_2
      L19_2 = A0_2._packs_wigets
      L20_2 = L11_2.id
      L19_2[L20_2] = L9_2
      L20_2 = L9_2
      L19_2 = L9_2.findWidget
      L21_2 = "item_name"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = TRSTR
      L21_2 = "cyber.pack_name."
      L22_2 = L11_2.id
      L23_2 = L3_2
      L21_2 = L21_2 .. L22_2 .. L23_2
      L20_2 = L20_2[L21_2]
      L19_2.caption = L20_2
      L21_2 = L9_2
      L20_2 = L9_2.findWidget
      L22_2 = "x_label"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = "x"
      L22_2 = L13_2.sale
      L21_2 = L21_2 .. L22_2
      L20_2.caption = L21_2
    end
  end
end

L12_1.load_packs = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.reskin
  if L1_2 then
    L1_2 = A0_2.reskin
    if L1_2 ~= "" then
      L1_2 = "_"
      L2_2 = A0_2.reskin
      L1_2 = L1_2 .. L2_2
      if L1_2 then
        goto lbl_13
      end
    end
  end
  L1_2 = ""
  ::lbl_13::
  L2_2 = 1
  L3_2 = 2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "pack_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A0_2._packs
      L7_2 = L7_2[L5_2]
      L8_2 = A0_2._packs_wigets
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L10_2 = L8_2
      L9_2 = L8_2.findWidget
      L11_2 = "rewards_container"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = ipairs
      L11_2 = L7_2.rewards
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L9_1.fill_random_cyber_chip
        L16_2 = L9_2
        L17_2 = {}
        L18_2 = L14_2.amount
        L17_2.amount = L18_2
        L18_2 = {}
        L19_2 = A0_2.reskin
        L18_2.reskin = L19_2
        L18_2.symbol = ""
        L15_2(L16_2, L17_2, L18_2)
      end
      L10_2 = L2_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L7_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_1
      L12_2 = L11_2
      L11_2 = L11_2.get_localized_price
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L8_2
      L12_2 = L8_2.findWidget
      L14_2 = "pack_btn"
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.caption = L11_2
      L13_2 = L1_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.cyber_offers
      L14_2 = L7_2.id
      L13_2 = L13_2[L14_2]
      L15_2 = L13_2
      L14_2 = L13_2.get_available_count
      L14_2 = L14_2(L15_2)
      L15_2 = 0 < L14_2
      L12_2.stateSelected = L15_2
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = "item_name"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = TRSTR
      L17_2 = "cyber.pack_name."
      L18_2 = L7_2.id
      L19_2 = L1_2
      L17_2 = L17_2 .. L18_2 .. L19_2
      L16_2 = L16_2[L17_2]
      L15_2.caption = L16_2
      L17_2 = L8_2
      L16_2 = L8_2.findWidget
      L18_2 = "x_label"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = "x"
      L18_2 = L10_2.sale
      L17_2 = L17_2 .. L18_2
      L16_2.caption = L17_2
    end
  end
end

L12_1.update_packs = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.get_gems_price_def
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.price
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = L6_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.start_thread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = L4_1.buy_cyber_items
      L1_3 = {}
      L0_3 = L0_3(L1_3)
      L1_3 = L1_1.instance
      L2_3 = L1_3
      L1_3 = L1_3.execute_drop
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = {}
        L2_3.mechanics = "shop"
        L2_3.k1 = "cyber"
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
          L6_3.k1 = "cyber"
          L6_3.type = "gems"
          L7_3 = L0_3.spent_currency
          L6_3.count = L7_3
          L7_3 = L1_1.instance
          L7_3 = L7_3.model
          L7_3 = L7_3.user
          L7_3 = L7_3.resources
          L7_3 = L7_3.gems
          L6_3.value = L7_3
          L3_3(L4_3, L5_3, L6_3)
        end
        L3_3 = require
        L4_3 = "window.cyber.chip_opening_modal"
        L3_3 = L3_3(L4_3)
        L4_3 = L3_3
        L5_3 = L0_3.rewards
        L6_3 = L1_3
        L7_3 = true
        L4_3 = L4_3(L5_3, L6_3, L7_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_gems_block
      L2_3(L3_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L12_1.on_buy_by_gems_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.cyber_offers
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

L12_1.buy_pack = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.cyber_offers
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_available_count
  L5_2 = L5_2(L6_2)
  L6_2 = 0 < L5_2
  L3_2.stateSelected = L6_2
end

L12_1.update_pack = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.get_season_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.card_reskin
  if L4_2 then
    L4_2 = "_"
    L5_2 = L3_2.card_reskin
    L4_2 = L4_2 .. L5_2
    if L4_2 then
      goto lbl_15
    end
  end
  L4_2 = ""
  ::lbl_15::
  L5_2 = TRSTR
  L6_2 = "cyber.pass.shop_hint"
  L7_2 = L4_2
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "gems_pack_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.show_popup
  L9_2 = L6_2
  L10_2 = L5_2
  L7_2(L8_2, L9_2, L10_2)
end

L12_1.on_gems_block_bg_MouseButtonClick = L14_1
return L12_1
