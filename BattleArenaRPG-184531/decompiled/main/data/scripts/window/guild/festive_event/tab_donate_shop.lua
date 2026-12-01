local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L12_1 = "ui.message_box"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = require
L15_1 = "ui.tab_page_base"
L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L14_1(L15_1)
L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
L13_1.name = "festive_shop"
L14_1 = "festive_event"
L15_1 = {}
L15_1.halloween = "halloween_panel_line"
L15_1.cyberd = "nx_common_panel_line"
L16_1 = {}
L16_1.halloween = "halloween_bg_panel"
L16_1.cyberd = "nx_common_panel"
L17_1 = {}
L17_1.halloween = "ui/guild/festive_event/halloween_donate_shop_tab.layout"
L17_1.cyberd = "ui/guild/festive_event/common_donate_shop_tab.layout"

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2._reskin
  A0_2._reskin = L2_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A0_2._reskin
  L5_2 = L17_1[L5_2]
  if not L5_2 then
    L5_2 = L17_1.cyberd
  end
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._packs = L2_2
  L2_2 = {}
  A0_2._packs_wigets = L2_2
end

L13_1._init = L18_1
L18_1 = {}
L18_1.cyberd = true

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "Colour"
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_bg_colour
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "video_ad"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "gems_block"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "pass_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.changeWidgetSkin
  L8_2 = A0_2._reskin
  L8_2 = L16_1[L8_2]
  if not L8_2 then
    L8_2 = L16_1.cyberd
  end
  L6_2(L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "pass_bg_skin"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.changeWidgetSkin
  L9_2 = A0_2._reskin
  L9_2 = L15_1[L9_2]
  if not L9_2 then
    L9_2 = L15_1.cyberd
  end
  L7_2(L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "video_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.changeWidgetSkin
  L10_2 = A0_2._reskin
  L10_2 = L16_1[L10_2]
  if not L10_2 then
    L10_2 = L16_1.cyberd
  end
  L8_2(L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "video_bg_skin"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.changeWidgetSkin
  L11_2 = A0_2._reskin
  L11_2 = L15_1[L11_2]
  if not L11_2 then
    L11_2 = L15_1.cyberd
  end
  L9_2(L10_2, L11_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "gems_bg"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.changeWidgetSkin
  L12_2 = A0_2._reskin
  L12_2 = L16_1[L12_2]
  if not L12_2 then
    L12_2 = L16_1.cyberd
  end
  L10_2(L11_2, L12_2)
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "gems_bg_skin"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.changeWidgetSkin
  L13_2 = A0_2._reskin
  L13_2 = L15_1[L13_2]
  if not L13_2 then
    L13_2 = L15_1.cyberd
  end
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.window
  L12_2 = L11_2
  L11_2 = L11_2.get_bp_panel_skins
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "top_panel"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L12_2
    L13_2 = L12_2.findWidget
    L15_2 = "panel_skin_1"
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L12_2
    L14_2 = L12_2.findWidget
    L16_2 = "panel_skin_2"
    L14_2 = L14_2(L15_2, L16_2)
    if L13_2 and L14_2 then
      L16_2 = L13_2
      L15_2 = L13_2.changeWidgetSkin
      L17_2 = L11_2
      L15_2(L16_2, L17_2)
      L15_2 = A0_2._reskin
      L15_2 = L18_1[L15_2]
      if L15_2 then
        L16_2 = L14_2
        L15_2 = L14_2.changeWidgetSkin
        L17_2 = L11_2
        L15_2(L16_2, L17_2)
      else
        L16_2 = L14_2
        L15_2 = L14_2.changeWidgetSkin
        L17_2 = "PanelEmpty"
        L15_2(L16_2, L17_2)
      end
    end
  end
end

L13_1.create_ui_elements = L19_1

function L19_1(A0_2, ...)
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
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L13_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  return L1_2
end

L13_1.get_model = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L14_1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.video_elements_ready
    return L1_2(L2_2)
  else
    L1_2 = false
    return L1_2
  end
end

L13_1.get_need_notification = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L14_1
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
  L2_2 = A0_2
  L1_2 = A0_2.pass_panel_update
  L1_2(L2_2)
end

L13_1.fill_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.is_enabled
  L3_2 = L14_1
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
  L2_2 = A0_2
  L1_2 = A0_2.pass_panel_update
  L1_2(L2_2)
end

L13_1.update_data = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "/icon_pass.nxi"
  L7_2 = TRSTR
  L8_2 = "festive.pass_name_legend."
  L9_2 = A0_2._reskin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "activate"
  L8_2 = L8_2(L9_2, L10_2)
  if not L5_2 then
    L10_2 = L8_2
    L9_2 = L8_2.changeWidgetSkin
    L11_2 = "nx_common_gold_button"
    L9_2(L10_2, L11_2)
    L9_2 = TRSTR
    L9_2 = L9_2.ACTIVATE
    L8_2.caption = L9_2
    L9_2 = TRSTR
    L10_2 = "festive.pass_name."
    L11_2 = A0_2._reskin
    L10_2 = L10_2 .. L11_2
    L7_2 = L9_2[L10_2]
  else
    L9_2 = L2_1.festive_event_settings
    L9_2 = L9_2.legend_pass_donate_id
    if L5_2 == L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.changeWidgetSkin
      L11_2 = "nx_common_green_button"
      L9_2(L10_2, L11_2)
      L9_2 = TRSTR
      L9_2 = L9_2["collection.rewards"]
      L8_2.caption = L9_2
      L6_2 = "/icon_pass_legend.nxi"
    else
      L9_2 = L2_1.festive_event_settings
      L9_2 = L9_2.advanced_pass_donate_id
      if L5_2 == L9_2 then
        L10_2 = L8_2
        L9_2 = L8_2.changeWidgetSkin
        L11_2 = "nx_common_gold_button"
        L9_2(L10_2, L11_2)
        L9_2 = TRSTR
        L9_2 = L9_2["subscribe.upgrade"]
        L8_2.caption = L9_2
        L6_2 = "/icon_pass_legend.nxi"
      else
        L9_2 = L2_1.festive_event_settings
        L9_2 = L9_2.pass_donate_id
        if L5_2 == L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.changeWidgetSkin
          L11_2 = "nx_common_gold_button"
          L9_2(L10_2, L11_2)
          L9_2 = TRSTR
          L9_2 = L9_2["subscribe.upgrade"]
          L8_2.caption = L9_2
          L6_2 = "/icon_pass_advanced.nxi"
          L9_2 = TRSTR
          L10_2 = "festive.pass_name_advanced."
          L11_2 = A0_2._reskin
          L10_2 = L10_2 .. L11_2
          L7_2 = L9_2[L10_2]
        end
      end
    end
  end
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "title"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.caption = L7_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "pass_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = application
  L10_2 = L10_2.resources
  L11_2 = L10_2
  L10_2 = L10_2.GetDelayedImage
  L12_2 = "gamedata/art/festive_event/"
  L13_2 = A0_2._reskin
  L14_2 = L6_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.image = L10_2
  L9_2 = L3_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_pass_window
    L0_3(L1_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L3_1.setup_button_click
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "pass"
  L10_2 = L10_2(L11_2, L12_2)
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_pass_window
    L0_3(L1_3)
  end
  
  L9_2(L10_2, L11_2)
end

L13_1.fill_pass = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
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
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/guild/festive_event/element_item_drop.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "video_element_icon"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L9_2(L10_2, L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  L5_2 = L5_2[1]
  L5_2.inheritsPick = true
  L6_2 = L9_1.fill_festive_element
  L7_2 = L5_2
  L8_2 = {}
  L8_2.name = "elements_rnd"
  L9_2 = A0_2._reskin
  L8_2.reskin = L9_2
  L9_2 = {}
  L9_2.size = 47
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "video_info_top_1"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "video_info_top_2"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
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
  L10_2 = TRSTR
  L11_2 = "festive.video_card.title."
  L12_2 = A0_2._reskin
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L9_2.caption = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.LayoutManager
  L10_2 = L10_2.getInstancePtr
  L10_2 = L10_2()
  L11_2 = L10_2
  L10_2 = L10_2.loadLayout
  L12_2 = "ui/guild/festive_event/element_item_mini.layout"
  L13_2 = ""
  L14_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L10_2 = L10_2[1]
  L10_2.inheritsPick = true
  L11_2 = L9_1.fill_festive_element
  L12_2 = L10_2
  L13_2 = {}
  L13_2.name = "elements_rnd"
  L14_2 = A0_2._reskin
  L13_2.reskin = L14_2
  L14_2 = {}
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = L3_1.set_icon_between_text
  L12_2 = L6_2
  L13_2 = L7_2
  L14_2 = L8_2
  L15_2 = 98
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = L3_1.setup_button_click
  L13_2 = L2_2
  L12_2 = L2_2.findWidget
  L14_2 = "video_ad"
  L12_2 = L12_2(L13_2, L14_2)
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "video_element_icon"
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = TRSTR
    L4_3 = "festive.video_cards.hint."
    L5_3 = A0_2._reskin
    L4_3 = L4_3 .. L5_3
    L3_3 = L3_3[L4_3]
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = L2_2
  L11_2 = L2_2.findWidget
  L13_2 = "ad_view_ad"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L2_2
  L12_2 = L2_2.findWidget
  L14_2 = "open_video"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L4_2
  L13_2 = L4_2.video_elements_ready
  L13_2 = L13_2(L14_2)
  if L13_2 then
    L11_2.visible = false
    L12_2.visible = true
    L13_2 = L3_1.setup_button_click
    L14_2 = L12_2
    
    function L15_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.open_video_cards
      L0_3(L1_3)
    end
    
    L13_2(L14_2, L15_2)
  else
    L11_2.visible = true
    L12_2.visible = false
    L13_2 = L1_1.instance
    L13_2 = L13_2.model
    L13_2 = L13_2.video_ad
    L14_2 = L14_1
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.get_used_count
    L16_2 = L3_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L13_2.def
    L15_2 = L15_2.count
    L16_2 = L1_1.instance
    L17_2 = L16_2
    L16_2 = L16_2.has_ads_subsription
    L16_2 = L16_2(L17_2)
    if L14_2 < L15_2 then
      A0_2.video_timer = nil
      L17_2 = nil
      if L16_2 then
        L18_2 = L0_1.format
        L19_2 = {}
        L20_2 = "#{icon_camera}"
        L21_2 = " "
        L22_2 = TRSTR
        L22_2 = L22_2["month_bonus_chest.get"]
        L20_2 = L20_2 .. L21_2 .. L22_2
        L19_2[1] = L20_2
        L18_2 = L18_2(L19_2)
        L17_2 = L18_2
      else
        L18_2 = L0_1.format
        L19_2 = {}
        L20_2 = TRSTR
        L20_2 = L20_2["video_ad.view"]
        L19_2[1] = L20_2
        L18_2 = L18_2(L19_2)
        L17_2 = L18_2
      end
      L11_2.caption = L17_2
    else
      A0_2.video_timer = true
      L18_2 = A0_2
      L17_2 = A0_2.get_video_time
      L17_2 = L17_2(L18_2)
      L18_2 = L0_1.format
      L19_2 = {}
      L20_2 = "#{icon_camera}"
      L21_2 = " "
      L22_2 = L5_1.timediff_tostring
      L23_2 = L17_2
      L22_2 = L22_2(L23_2)
      L20_2 = L20_2 .. L21_2 .. L22_2
      L19_2[1] = L20_2
      L18_2 = L18_2(L19_2)
      L11_2.caption = L18_2
    end
    L17_2 = L1_1.instance
    L17_2 = L17_2.video_ad
    L18_2 = L17_2
    L17_2 = L17_2.is_available
    L19_2 = L14_1
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L11_2.stateSelected = true
      A0_2._need_check_video_available = false
    else
      L11_2.stateSelected = false
      L17_2 = L14_2 < L15_2
      A0_2._need_check_video_available = L17_2
    end
    L17_2 = L3_1.setup_button_click
    L18_2 = L11_2
    
    function L19_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.view_video
      L2_3 = L11_2
      L0_3(L1_3, L2_3)
      L0_3 = L16_2
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.open_video_cards
        L0_3(L1_3)
      end
    end
    
    L17_2(L18_2, L19_2)
  end
  L14_2 = L4_2
  L13_2 = L4_2.get_def_video_views_count
  L13_2 = L13_2(L14_2)
  L15_2 = L4_2
  L14_2 = L4_2.get_video_views_count
  L14_2 = L14_2(L15_2)
  L15_2 = 100
  L16_2 = L15_2 / L13_2
  L18_2 = L2_2
  L17_2 = L2_2.findWidget
  L19_2 = "progress"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = L2_2
  L18_2 = L2_2.findWidget
  L20_2 = "progress_label"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L14_2
  L20_2 = "/"
  L21_2 = L13_2
  L19_2 = L19_2 .. L20_2 .. L21_2
  L18_2.caption = L19_2
  L17_2.progressRange = L15_2
  L19_2 = L14_2 * L16_2
  L17_2.progressPosition = L19_2
end

L13_1.fill_video = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.video_elements_ready
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L4_1.festive_take_video_ad_elements
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = L1_2
    L4_2 = L1_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = {}
      L5_2.mechanics = "video_adv"
      L5_2.type = "festive_item"
      L6_2 = L7_1.stat_rewards
      L7_2 = L3_2.rewards
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = require
      L7_2 = "window.guild.festive_event.elements_opening_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L3_2.rewards
      L9_2 = L4_2
      L10_2 = false
      L11_2 = A0_2._reskin
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
    end
  end
end

L13_1.open_video_cards = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L14_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = L14_1
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = L14_1
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L2_2.model
    L4_2 = L4_2.video_ad
    L5_2 = L14_1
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

L13_1.view_video = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L13_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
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

L13_1.update = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.video_ad_festive_reward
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

L13_1.process_events = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "video_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "ad_view_ad"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_video_time
  L3_2 = L3_2(L4_2)
  if L3_2 <= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_video
    L4_2(L5_2)
    return
  end
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = "#{icon_camera}"
  L7_2 = " "
  L8_2 = L5_1.timediff_tostring
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
end

L13_1.update_video_timer = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.video_ad
  L4_2 = L14_1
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

L13_1.get_video_time = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gems_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_gems_price_def
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "gems_black_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.changeWidgetSkin
  L8_2 = "nx_action_dark_bg"
  L6_2(L7_2, L8_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "gems_pack_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/festive_event/"
  L10_2 = A0_2._reskin
  L11_2 = "/pack_gems.nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.price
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
      goto lbl_50
    end
  end
  L11_2 = L7_1.colors
  L11_2 = L11_2.insufficient
  ::lbl_50::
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
  L12_2 = MyGUI
  L12_2 = L12_2.LayoutManager
  L12_2 = L12_2.getInstancePtr
  L12_2 = L12_2()
  L13_2 = L12_2
  L12_2 = L12_2.loadLayout
  L14_2 = "ui/guild/festive_event/element_item_drop.layout"
  L15_2 = ""
  L16_2 = L7_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L12_2 = L12_2[1]
  L13_2 = L9_1.fill_festive_element
  L14_2 = L12_2
  L15_2 = {}
  L15_2.name = "elements_rnd"
  L16_2 = L4_2.reward_amount
  L15_2.amount = L16_2
  L16_2 = A0_2._reskin
  L15_2.reskin = L16_2
  L16_2 = {}
  L16_2.size = 33
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = L12_2
  L13_2 = L12_2.eventMouseButtonPressed
  
  function L15_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = TRSTR
    L2_3 = "festive_element."
    L3_3 = A0_2._reskin
    L2_3 = L2_3 .. L3_3
    L1_3 = L1_3[L2_3]
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L13_2(L14_2, L15_2)
  L14_2 = L1_2
  L13_2 = L1_2.findWidget
  L15_2 = "item_name"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = TRSTR
  L15_2 = "festive.gems_pack_name."
  L16_2 = A0_2._reskin
  L15_2 = L15_2 .. L16_2
  L14_2 = L14_2[L15_2]
  L13_2.caption = L14_2
end

L13_1.update_gems_block = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L2_1.festive_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L8_1.donate_type
    L8_2 = L8_2.festive_offer
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._packs
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

L13_1.fill_packs = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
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
      L8_2 = L6_2
      L7_2 = L6_2.destroyAllChilds
      L7_2(L8_2)
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = "ui/guild/festive_event/pack_item.layout"
      L10_2 = ""
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "bg_panel"
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = L8_2
      L9_2 = L8_2.changeWidgetSkin
      L11_2 = A0_2._reskin
      L11_2 = L16_1[L11_2]
      if not L11_2 then
        L11_2 = L16_1.cyberd
      end
      L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L9_2 = L7_2.findWidget
      L11_2 = "pack_icon"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = application
      L10_2 = L10_2.resources
      L11_2 = L10_2
      L10_2 = L10_2.GetDelayedImage
      L12_2 = "gamedata/art/festive_event/"
      L13_2 = A0_2._reskin
      L14_2 = "/pack_"
      L15_2 = L5_2
      L16_2 = ".nxi"
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.image = L10_2
      L10_2 = A0_2._packs
      L10_2 = L10_2[L5_2]
      L12_2 = L7_2
      L11_2 = L7_2.findWidget
      L13_2 = "rewards_container"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L2_1.donate
      L12_2 = L12_2.by_id
      L13_2 = L10_2.id
      L12_2 = L12_2[L13_2]
      L14_2 = L1_2
      L13_2 = L1_2.get_vip_bonus_gems
      L15_2 = L12_2.gems
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = L7_2
      L14_2 = L7_2.findWidget
      L16_2 = "gems_black_bg"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L14_2
      L15_2 = L14_2.changeWidgetSkin
      L17_2 = "nx_action_dark_bg"
      L15_2(L16_2, L17_2)
      if 0 < L13_2 then
        L16_2 = L11_2
        L15_2 = L11_2.findWidget
        L17_2 = "gems_root"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = {}
        L16_2.string_type = "gems"
        L17_2 = L8_1.reward_type
        L17_2 = L17_2.gems
        L16_2.type = L17_2
        L16_2.amount = L13_2
        L17_2 = L9_1.fill_event_reward
        L18_2 = L15_2
        L19_2 = L16_2
        L20_2 = {}
        L20_2.is_mini_30 = true
        L17_2(L18_2, L19_2, L20_2)
        L18_2 = L15_2
        L17_2 = L15_2.eventMouseButtonPressed
        
        function L19_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = TRSTR
          L1_3 = L1_3.gems
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L17_2(L18_2, L19_2)
      end
      L15_2 = ipairs
      L16_2 = L10_2.rewards
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L21_2 = L11_2
        L20_2 = L11_2.findWidget
        L22_2 = "element_root"
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = L9_1.fill_festive_element
        L22_2 = L20_2
        L23_2 = {}
        L23_2.name = "elements_rnd"
        L24_2 = L19_2.amount
        L23_2.amount = L24_2
        L24_2 = A0_2._reskin
        L23_2.reskin = L24_2
        L24_2 = {}
        L24_2.size = 33
        L21_2(L22_2, L23_2, L24_2)
        L22_2 = L20_2
        L21_2 = L20_2.eventMouseButtonPressed
        
        function L23_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = TRSTR
          L2_3 = "festive.rnd_pack."
          L3_3 = A0_2._reskin
          L2_3 = L2_3 .. L3_3
          L1_3 = L1_3[L2_3]
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L21_2(L22_2, L23_2)
      end
      L15_2 = L10_1
      L16_2 = L15_2
      L15_2 = L15_2.get_localized_price
      L17_2 = L12_2
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L7_2
      L16_2 = L7_2.findWidget
      L18_2 = "pack_btn"
      L16_2 = L16_2(L17_2, L18_2)
      L16_2.caption = L15_2
      L17_2 = L3_1.setup_button_click
      L18_2 = L16_2
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.buy_pack
          L3_3 = L10_2
          L4_3 = L7_2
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
      L18_2 = L7_2
      L17_2 = L7_2.findWidget
      L19_2 = "block_bg"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L17_2
      L17_2 = L17_2.eventMouseButtonPressed
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = TRSTR
        L2_3 = "festive.rnd_pack."
        L3_3 = A0_2._reskin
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
      L18_2 = L7_2
      L17_2 = L7_2.findWidget
      L19_2 = "bg_skin"
      L17_2 = L17_2(L18_2, L19_2)
      L19_2 = L17_2
      L18_2 = L17_2.changeWidgetSkin
      L20_2 = A0_2._reskin
      L20_2 = L15_1[L20_2]
      if not L20_2 then
        L20_2 = L15_1.cyberd
      end
      L18_2(L19_2, L20_2)
      L18_2 = L1_1.instance
      L18_2 = L18_2.model
      L18_2 = L18_2.festive_offers
      L19_2 = L10_2.id
      L18_2 = L18_2[L19_2]
      L20_2 = L18_2
      L19_2 = L18_2.get_available_count
      L19_2 = L19_2(L20_2)
      L20_2 = 0 < L19_2
      L16_2.stateSelected = L20_2
      L20_2 = A0_2._packs_wigets
      L21_2 = L10_2.id
      L20_2[L21_2] = L7_2
      L21_2 = L7_2
      L20_2 = L7_2.findWidget
      L22_2 = "item_name"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = TRSTR
      L22_2 = "festive.pack_name."
      L23_2 = L10_2.id
      L24_2 = "."
      L25_2 = A0_2._reskin
      L22_2 = L22_2 .. L23_2 .. L24_2 .. L25_2
      L21_2 = L21_2[L22_2]
      L20_2.caption = L21_2
      L22_2 = L7_2
      L21_2 = L7_2.findWidget
      L23_2 = "x_label"
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = "x"
      L23_2 = L12_2.sale
      L22_2 = L22_2 .. L23_2
      L21_2.caption = L22_2
      L22_2 = L7_2
      L21_2 = L7_2.findWidget
      L23_2 = "vip_text"
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = L0_1.format
      L23_2 = {}
      L24_2 = TRSTR
      L24_2 = L24_2["vip_shop.base_gems_format"]
      L25_2 = L12_1.int_to_string
      L26_2 = L12_2.vip_points
      L25_2 = L25_2(L26_2)
      L23_2.points = L25_2
      L23_2[1] = L24_2
      L22_2 = L22_2(L23_2)
      L21_2.caption = L22_2
    end
  end
end

L13_1.load_packs = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
    if L5_2 then
      L6_2 = A0_2._packs
      L6_2 = L6_2[L4_2]
      L7_2 = A0_2._packs_wigets
      L8_2 = L6_2.id
      L7_2 = L7_2[L8_2]
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "rewards_container"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = ipairs
      L10_2 = L6_2.rewards
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.fill_festive_element
        L16_2 = L8_2
        L15_2 = L8_2.findWidget
        L17_2 = "element_root"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = {}
        L16_2.name = "elements_rnd"
        L17_2 = L13_2.amount
        L16_2.amount = L17_2
        L17_2 = A0_2._reskin
        L16_2.reskin = L17_2
        L17_2 = {}
        L17_2.size = 33
        L14_2(L15_2, L16_2, L17_2)
      end
      L9_2 = L2_1.donate
      L9_2 = L9_2.by_id
      L10_2 = L6_2.id
      L9_2 = L9_2[L10_2]
      L10_2 = L10_1
      L11_2 = L10_2
      L10_2 = L10_2.get_localized_price
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L7_2
      L11_2 = L7_2.findWidget
      L13_2 = "pack_btn"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.caption = L10_2
      L12_2 = L1_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.festive_offers
      L13_2 = L6_2.id
      L12_2 = L12_2[L13_2]
      L14_2 = L12_2
      L13_2 = L12_2.get_available_count
      L13_2 = L13_2(L14_2)
      L14_2 = 0 < L13_2
      L11_2.stateSelected = L14_2
      L15_2 = L7_2
      L14_2 = L7_2.findWidget
      L16_2 = "item_name"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = TRSTR
      L16_2 = "festive.pack_name."
      L17_2 = L6_2.id
      L18_2 = "."
      L19_2 = A0_2._reskin
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
      L15_2 = L15_2[L16_2]
      L14_2.caption = L15_2
      L16_2 = L7_2
      L15_2 = L7_2.findWidget
      L17_2 = "x_label"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = "x"
      L17_2 = L9_2.sale
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
    end
  end
end

L13_1.update_packs = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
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
    L7_2 = A0_2.window
    L7_2 = L7_2._controller
    L8_2 = L7_2
    L7_2 = L7_2.can_join
    L7_2 = L7_2(L8_2)
    L9_2 = A0_2
    L8_2 = A0_2.start_thread
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L7_2
      if not L0_3 then
        L0_3 = L11_1.show_and_wait
        L1_3 = {}
        L2_3 = TRSTR
        L3_3 = "action.festive_event_"
        L4_3 = A0_2._reskin
        L5_3 = ".title"
        L3_3 = L3_3 .. L4_3 .. L5_3
        L2_3 = L2_3[L3_3]
        L1_3.caption = L2_3
        L2_3 = TRSTR
        L2_3 = L2_3["festive_event.buy_pack.alert"]
        L1_3.text = L2_3
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["shop.purchase"]
        L2_3.text = L3_3
        L1_3.ok = L2_3
        L2_3 = {}
        L2_3.red = true
        L3_3 = TRSTR
        L3_3 = L3_3.CANCEL
        L2_3.text = L3_3
        L1_3.cancel = L2_3
        L0_3 = L0_3(L1_3)
        if L0_3 ~= "ok" then
          return
        end
      end
      L0_3 = L4_1.buy_festive_elements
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
        L2_3.k1 = "festive_event"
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
          L6_3.k1 = "festive_event"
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
        L4_3 = "window.guild.festive_event.elements_opening_modal"
        L3_3 = L3_3(L4_3)
        L4_3 = L3_3
        L5_3 = L0_3.rewards
        L6_3 = L1_3
        L7_3 = true
        L8_3 = A0_2._reskin
        L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.update_gems_block
      L2_3(L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
end

L13_1.on_buy_by_gems_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.festive_offers
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.window
    L4_2 = L4_2._controller
    L5_2 = L4_2
    L4_2 = L4_2.can_join
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.start_thread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L4_2
      if not L0_3 then
        L0_3 = L11_1.show_and_wait
        L1_3 = {}
        L2_3 = TRSTR
        L3_3 = "action.festive_event_"
        L4_3 = A0_2._reskin
        L5_3 = ".title"
        L3_3 = L3_3 .. L4_3 .. L5_3
        L2_3 = L2_3[L3_3]
        L1_3.caption = L2_3
        L2_3 = TRSTR
        L2_3 = L2_3["festive_event.buy_pack.alert"]
        L1_3.text = L2_3
        L2_3 = {}
        L3_3 = TRSTR
        L3_3 = L3_3["shop.purchase"]
        L2_3.text = L3_3
        L1_3.ok = L2_3
        L2_3 = {}
        L2_3.red = true
        L3_3 = TRSTR
        L3_3 = L3_3.CANCEL
        L2_3.text = L3_3
        L1_3.cancel = L2_3
        L0_3 = L0_3(L1_3)
        if L0_3 ~= "ok" then
          return
        end
      end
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
    
    L5_2(L6_2, L7_2)
  end
end

L13_1.buy_pack = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.festive_offers
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_available_count
  L5_2 = L5_2(L6_2)
  L6_2 = 0 < L5_2
  L3_2.stateSelected = L6_2
end

L13_1.update_pack = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = TRSTR
  L3_2 = "festive.gems_pack_name."
  L4_2 = A0_2._reskin
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "gems_pack_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_popup
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.on_gems_block_bg_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_popup = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.show_pass_window = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.on_purchase_battle_pass_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "top_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "pass_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "purchase_battle_pass"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.has_all_passes
  L10_2 = L2_2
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
    L9_2 = L3_2
    L8_2 = L3_2.has_pass
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.changeWidgetSkin
      L10_2 = "nx_common_gold_button"
      L8_2(L9_2, L10_2)
      L8_2 = TRSTR
      L8_2 = L8_2["subscribe.upgrade"]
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
  end
  L9_2 = A0_2
  L8_2 = A0_2.fill_pass_info
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
end

L13_1.pass_panel_update = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "top_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "benefit_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/festive_event/"
  L8_2 = A0_2._reskin
  L9_2 = "/pass_coins.nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "lable"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "#67EF54"
  L7_2 = "#0fe7ff"
  L8_2 = "#ffffff"
  if A1_2 then
    L9_2 = L2_1.festive_event_settings
    L9_2 = L9_2.legend_pass_donate_id
    if A1_2 == L9_2 then
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.full_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = "#ffe21d"
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_legend."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.legend_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
  end
  else
    if A1_2 then
      L9_2 = L2_1.festive_event_settings
      L9_2 = L9_2.advanced_pass_donate_id
      if A1_2 == L9_2 then
        L9_2 = L0_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L12_2 = "festive_event.advanced_pass_description."
        L13_2 = A0_2._reskin
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L12_2 = "#ffe21d"
        L13_2 = TRSTR
        L14_2 = "festive.pass_name_legend."
        L15_2 = A0_2._reskin
        L14_2 = L14_2 .. L15_2
        L13_2 = L13_2[L14_2]
        L14_2 = L8_2
        L12_2 = L12_2 .. L13_2 .. L14_2
        L10_2.pass = L12_2
        L12_2 = L6_2
        L13_2 = "x"
        L14_2 = L2_1.festive_event_settings
        L14_2 = L14_2.legend_mult
        L15_2 = L8_2
        L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
        L10_2.bonus2 = L12_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L5_2.caption = L9_2
    end
    elseif A1_2 then
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.advanced_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_advanced."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass = L12_2
      L12_2 = "x"
      L13_2 = L2_1.festive_event_settings
      L13_2 = L13_2.pass_mult
      L12_2 = L12_2 .. L13_2
      L10_2.bonus1 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.advanced_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus2 = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
    else
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.no_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass1 = L12_2
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_advanced."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass2 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.pass_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus1 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.advanced_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus2 = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
    end
  end
end

L13_1.fill_pass_info = L19_1
return L13_1
