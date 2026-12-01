local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.chest"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.offers_shop.content_base"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L10_1 = "offer_shop"
L9_1.name = "video_ad"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._root
  if not L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/offers_shop/video_ad_panel.layout"
    L5_2 = ""
    L6_2 = A0_2._container
    L7_2 = L6_2
    L6_2 = L6_2.findSkinWidget
    L8_2 = "content_page"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2 = L2_2[1]
    A0_2._root = L2_2
    L2_2 = A0_2._root
    L2_2.visible = false
    L2_2 = A0_2._root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "ad_view_ad"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.eventMouseButtonClick
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_video_ad_play
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2.available
  L4_2 = L3_2
  L3_2 = L3_2.check_offer_video
  L3_2 = L3_2(L4_2)
  if L3_2 then
    A0_2.order = 10
  else
    A0_2.order = -10
  end
  A0_2.action_name = "video_ad"
  A0_2._last_check_at = 0
  L4_2 = L2_1.use_video_offer
  L4_2 = L4_2.chest_type
  A0_2.chest_type = L4_2
  A0_2._timer = 0
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.activate
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.update_offer_video
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_status_visual
  L1_2(L2_2)
end

L9_1.activate = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.deactivate
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.deactivate = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_chest
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_rewards
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_status_visual
  L1_2(L2_2)
end

L9_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_new
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.available
    L2_2 = L1_2
    L1_2 = L1_2.update_offer_video
    L1_2(L2_2)
  end
end

L9_1.update_notification_state = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.visible
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.available
    L2_2 = L1_2
    L1_2 = L1_2.is_new_offer_video
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L9_1.is_new = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["video_offer.name"]
  return L1_2
end

L9_1.get_name = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = assert
  L4_2 = A0_2._root
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_status
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.model
  L3_2 = L3_2.video_ad
  L3_2 = L3_2.offer_shop
  L3_2 = L3_2.progress
  A0_2._progress = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.configure_progress
  L3_2(L4_2)
  A0_2.visible = true
end

L9_1.process = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._chest
  if L1_2 then
    L1_2 = A0_2._chest
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
    return
  end
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "open_window"
  L4_2 = {}
  L4_2.mechanics = "video_adv"
  L5_2 = L10_1
  L4_2.k1 = L5_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_glow"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/offer_packs/bg_glow.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_art"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/offer_packs/big_item_glow.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = require
    L2_3 = "window.offers_shop.video_chest_info"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3
    L3_3 = L1_1.chest_types
    L3_3 = L3_3.by_type
    L4_3 = A0_2.chest_type
    L3_3 = L3_3[L4_3]
    L2_3 = L2_3(L3_3)
    L4_3 = L2_3
    L3_3 = L2_3.show
    L3_3(L4_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.video_offer_double
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "vip"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L2_2.caption = "x2"
    L3_2 = MyGUI
    L3_2 = L3_2.Align
    L3_2 = L3_2.parse
    L4_2 = "Right VCenter"
    L3_2 = L3_2(L4_2)
    L2_2.textAlign = L3_2
  else
    L3_2 = L4_1.get_vip_unlock_level
    L4_2 = "video_offer_double"
    L3_2 = L3_2(L4_2)
    L4_2 = "#FFEF98x2"
    L5_2 = TRSTR
    L5_2 = L5_2["common.for"]
    L6_2 = L7_1.format_vip
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2.caption = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L2_2.textAlign = L4_2
  end
  L3_2 = L6_1
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.load
  L6_2 = {}
  L7_2 = A0_2.chest_type
  L6_2.type = L7_2
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "chest"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.widget = L7_2
  L6_2.scale = 0.32
  L7_2 = {}
  L8_2 = 25
  L9_2 = 44
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.play
  L6_2 = "static"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  A0_2._chest = L3_2
end

L9_1.show_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._progress
  L2_2 = L1_1.video_ad_offers
  L2_2 = L2_2.by_stage_sorted
  L2_2 = #L2_2
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.has_ads_subsription
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  if L3_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = "#{icon_camera}"
    L8_2 = " "
    L9_2 = TRSTR
    L9_2 = L9_2["month_bonus_chest.get"]
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["video_offer.view"]
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = A0_2._root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "ad_view_ad"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findSkinWidget
  L7_2 = "purchase_bnt_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L5_2 = A0_2._root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "progress"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.progressRange = L2_2
  L5_2.progressPosition = L1_2
end

L9_1.configure_progress = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "captions_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.destroyAllChilds
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league_level
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = A0_2._root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.width
  L9_2 = L1_1.video_ad_offers
  L9_2 = L9_2.by_stage_sorted
  L9_2 = #L9_2
  L8_2 = L8_2 / L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  L9_2 = {}
  L9_2.scale = 1.25
  L10_2 = A0_2._window
  L10_2 = L10_2.item_popup
  L9_2.popup = L10_2
  L10_2 = {}
  L11_2 = L1_2.height
  L11_2 = L11_2 / 2
  L11_2 = L7_2 - L11_2
  L10_2.x = L11_2
  L10_2.y = 0
  L11_2 = {}
  A0_2._rewards = L11_2
  L11_2 = ipairs
  L12_2 = L1_1.video_ad_offers
  L12_2 = L12_2.by_stage_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L1_1.get_level_rewards
    L17_2 = L15_2.rewards
    L18_2 = L6_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L16_2[1]
    if L17_2 then
      L18_2 = A0_2._progress
      L18_2 = L14_2 <= L18_2
      L9_2.disabled = L18_2
      L18_2 = L5_1.create_mini_reward_item
      L19_2 = L1_2
      L20_2 = L17_2
      L21_2 = L10_2
      L22_2 = L9_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L20_2 = L2_2
      L19_2 = L2_2.createWidget
      L21_2 = "TextWidget"
      L22_2 = "nx_label_h5"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = L10_2.x
      L24_2 = L24_2 - 3
      L25_2 = 0
      L26_2 = 45
      L27_2 = L2_2.height
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L24_2 = L24_2()
      L25_2 = ""
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2.parse
      L21_2 = "Center"
      L20_2 = L20_2(L21_2)
      L19_2.textAlign = L20_2
      L20_2 = L9_2.disabled
      if L20_2 then
        L20_2 = TRSTR
        L20_2 = L20_2["video_offer.taken"]
        if L20_2 then
          goto lbl_108
        end
      end
      L20_2 = L0_1.format
      L21_2 = {}
      L22_2 = TRSTR
      L22_2 = L22_2["video_offer.video_num"]
      L21_2.num = L14_2
      L21_2[1] = L22_2
      L20_2 = L20_2(L21_2)
      ::lbl_108::
      L21_2 = "#fbcc0f"
      L22_2 = L20_2
      L21_2 = L21_2 .. L22_2
      L19_2.caption = L21_2
      L21_2 = L9_2.disabled
      if L21_2 then
        L22_2 = L1_2
        L21_2 = L1_2.createWidget
        L23_2 = "Widget"
        L24_2 = "nx_common_choose_tick"
        L25_2 = MyGUI
        L25_2 = L25_2.IntCoord
        L26_2 = L10_2.x
        L26_2 = L26_2 + 15
        L27_2 = 0
        L28_2 = 20
        L29_2 = 18
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
        L26_2 = MyGUI
        L26_2 = L26_2.Align
        L26_2 = L26_2()
        L27_2 = ""
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
        L21_2.needMouse = false
      end
      L21_2 = A0_2._rewards
      L21_2[L14_2] = L18_2
      L21_2 = L10_2.x
      L21_2 = L21_2 + L7_2
      L10_2.x = L21_2
    else
      L19_2 = L2_2
      L18_2 = L2_2.createWidget
      L20_2 = "TextWidget"
      L21_2 = "nx_label_h5"
      L22_2 = MyGUI
      L22_2 = L22_2.IntCoord
      L23_2 = L10_2.x
      L23_2 = L23_2 + 5
      L24_2 = 0
      L25_2 = 45
      L26_2 = L2_2.height
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L23_2 = MyGUI
      L23_2 = L23_2.Align
      L23_2 = L23_2()
      L24_2 = ""
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2.parse
      L20_2 = "Center"
      L19_2 = L19_2(L20_2)
      L18_2.textAlign = L19_2
      L19_2 = "#fbcc0f"
      L20_2 = L0_1.format
      L21_2 = {}
      L22_2 = TRSTR
      L22_2 = L22_2["video_offer.video_num"]
      L21_2.num = L14_2
      L21_2[1] = L22_2
      L20_2 = L20_2(L21_2)
      L19_2 = L19_2 .. L20_2
      L18_2.caption = L19_2
      break
    end
  end
end

L9_1.fill_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._last_check_at
  L3_2 = A2_2 - L3_2
  if 5 < L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_status
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2._is_available
  if not L3_2 then
    L3_2 = A0_2.is_active
    if L3_2 then
      L3_2 = A0_2._timer
      L3_2 = A2_2 - L3_2
      if 1 <= L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_timer
        L5_2 = A1_2
        L6_2 = A2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L9_1.process_update = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._timer = A2_2
  L3_2 = A0_2._root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "dnt_available"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.model
  L4_2 = L4_2.video_ad
  L4_2 = L4_2.offer_shop
  L6_2 = L4_2
  L5_2 = L4_2.get_lost_time
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["video_offer.timer"]
    L9_2 = L8_1.timediff_tostring
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L7_2.timer = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L3_2.caption = L6_2
    if L5_2 == 0 then
      A0_2._last_check_at = 0
    end
  else
    L6_2 = TRSTR
    L6_2 = L6_2["video_offer.not_available"]
    L3_2.caption = L6_2
  end
end

L9_1.update_timer = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.update_is_new
  L1_2(L2_2)
  L1_2 = A0_2._root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ad_view_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._is_available
  L1_2.visible = L2_2
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "timer_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._is_available
  L3_2 = not L3_2
  L2_2.visible = L3_2
end

L9_1.update_status_visual = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.available
  L4_2 = L3_2
  L3_2 = L3_2.check_offer_video
  L3_2 = L3_2(L4_2)
  A0_2._is_available = L3_2
  A0_2._last_check_at = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_status_visual
  L3_2(L4_2)
end

L9_1.update_status = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  A0_2._is_available = false
  L2_2 = A0_2
  L1_2 = A0_2.update_status_visual
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.show_ad
  L3_2 = "offer_shop"
  L4_2 = {}
  L5_2 = A0_2._progress
  L5_2 = L5_2 + 1
  L4_2.idx = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L9_1.on_video_ad_play = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.video_ad_offer_shop_reward
  if L2_2 then
    L2_2 = A1_2.video_ad_offer_shop_reward
    L3_2 = L2_2.data
    L3_2 = L3_2.idx
    if L3_2 then
      L3_2 = L2_2.data
      L3_2 = L3_2.idx
      L4_2 = A0_2._progress
      L4_2 = L4_2 + 1
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.accept_reward
        L5_2 = L2_2.data
        L5_2 = L5_2.idx
        L6_2 = L2_2.cmd
        L7_2 = L2_2.drop
        L3_2(L4_2, L5_2, L6_2, L7_2)
      end
    end
  end
end

L9_1.process_events = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = L3_1.instance
    L1_3 = {}
    L1_3.mechanics = "video_offer"
    L2_3 = L3_1.instance
    L2_3 = L2_3.model
    L2_3 = L2_3.user
    L3_3 = L2_3
    L2_3 = L2_3.get_vip_level
    L2_3 = L2_3(L3_3)
    L1_3.k3 = L2_3
    L2_3 = A2_2.chest
    if L2_3 then
      L2_3 = A2_2.chest
      L3_3 = {}
      L4_3 = L4_1.combine_rewards
      L5_3 = {}
      L6_3 = A2_2.rewards
      L5_3[1] = L6_3
      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3)
      L3_3[1] = L4_3
      L3_3[2] = L5_3
      L3_3[3] = L6_3
      L3_3[4] = L7_3
      L3_3[5] = L8_3
      L3_3[6] = L9_3
      L3_3[7] = L10_3
      L4_3 = A2_2.chest
      L4_3 = L4_3.count
      if not L4_3 then
        L4_3 = 1
      end
      L5_3 = A0_2._chest
      L6_3 = L5_3
      L5_3 = L5_3.get_absolute_position
      L5_3 = L5_3(L6_3)
      L6_3 = L4_1.stat_rewards
      L7_3 = L3_3
      L8_3 = L1_3
      L6_3(L7_3, L8_3)
      L6_3 = require
      L7_3 = "window.chest.chest_opening_bonus_modal"
      L6_3 = L6_3(L7_3)
      L7_3 = L6_3
      L8_3 = {}
      L9_3 = L2_3.type
      L8_3.type = L9_3
      L9_3 = L2_3.level
      L8_3.league = L9_3
      L8_3.chest_pos = L5_3
      L8_3.scale = 0.3
      L9_3 = 1 < L4_3 and L9_3
      L8_3.multiple_chests = L9_3
      L9_3 = L3_3
      L10_3 = A3_2
      L7_3 = L7_3(L8_3, L9_3, L10_3)
      L9_3 = L7_3
      L8_3 = L7_3.show
      L8_3(L9_3)
      L9_3 = L7_3
      L8_3 = L7_3.wait_close
      L8_3(L9_3)
    else
      L2_3 = A0_2._rewards
      L3_3 = A1_2
      L2_3 = L2_3[L3_3]
      if L2_3 then
        L2_3 = L7_1.drop_rewards_widget
        L3_3 = A0_2._rewards
        L4_3 = A1_2
        L3_3 = L3_3[L4_3]
        L4_3 = A3_2
        L2_3(L3_3, L4_3)
      end
      L2_3 = L4_1.stat_rewards
      L3_3 = A2_2.rewards
      L4_3 = L1_3
      L5_3 = {}
      L5_3.mechanics = "video_offer"
      L2_3(L3_3, L4_3, L5_3)
    end
    L3_3 = L0_3
    L2_3 = L0_3.server_time
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.process
    L5_3 = L0_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.show_chest
    L3_3(L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.fill_rewards
    L3_3(L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.update_status_visual
    L3_3(L4_3)
  end
  
  L4_2(L5_2, L6_2)
end

L9_1.accept_reward = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_panel"
  return L1_2
end

L9_1.get_list_skin = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 20
  L3_2 = A0_2._container
  L3_2.visible = true
  L3_2 = A0_2._root
  L3_2.visible = true
  L3_2 = A0_2._root
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = A0_2._container
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A0_2._container
  L6_2 = L6_2.left
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L4_2 = A0_2._container
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2._container
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = L3_2 + L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L4_2 = A1_2 + L3_2
  A1_2 = L4_2 + L2_2
  return A1_2
end

L9_1.update_content = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.setup_offers_page
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._root
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L9_1.setup_offers_page = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._root
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L9_1.is_visible = L11_1
return L9_1
