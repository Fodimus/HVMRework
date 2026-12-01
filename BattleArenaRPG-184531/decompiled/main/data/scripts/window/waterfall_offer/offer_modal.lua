local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "waterfall_offer_modal"

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/waterfall_offer/offer_window.layout"
  A0_2._time = 0
  A0_2._lock_close = false
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/calendar/day_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.waterfall_offer
  L3_2 = L2_2
  L2_2 = L2_2.get_active_offer
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._offer = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._offer
  L3_2 = L2_2
  L2_2 = L2_2.get_end_at
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 - L1_2
  if 0 < L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L9_1.timediff_tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = A0_2._lock_close
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L12_1.update_timer = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    A0_2._time = 0
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L12_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.title_text
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "main_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/waterfall/back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2._offer
  L2_2 = L1_2
  L1_2 = L1_2.get_offer_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.bonus
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "x_label"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = "x"
    L4_2 = L1_2
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "benefit"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["newbie_offer.benefit"]
    L6_2 = L1_2 * 100
    L4_2.count = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "benefit_bg"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "buy"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._offer
  L4_2 = L3_2
  L3_2 = L3_2.get_offer_def
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.donate
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.caption = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "vip_points"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["vip_shop.base_gems_format"]
  L8_2 = L3_2.vip_points
  L6_2.points = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L6_1.setup_button_click
  L5_2 = L2_2
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.inapp_click
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_data
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_rewards_panel
  L4_2(L5_2)
end

L12_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._offer
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      A0_2._lock_close = true
      L3_2 = A0_2
      L2_2 = A0_2.start_thread
      
      function L4_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.pre_donate
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = L8_1.purchas_item_select
          L1_3 = A0_2._offer
          L2_3 = L1_3
          L1_3 = L1_3.get_offer_def
          L1_3 = L1_3(L2_3)
          L1_3 = L1_3.donate
          L2_3 = A0_2
          L3_3 = A0_2.root
          L4_3 = L3_3
          L3_3 = L3_3.findWidget
          L5_3 = "rewards_panel"
          L3_3 = L3_3(L4_3, L5_3)
          L4_3 = true
          L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
          if L0_3 then
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.close
            L0_3(L1_3)
          else
            A0_2._lock_close = nil
          end
        else
          A0_2._lock_close = nil
        end
      end
      
      L2_2(L3_2, L4_2)
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
end

L12_1.inapp_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = #L1_2
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = 0
  ::lbl_9::
  if 0 < L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "rewards_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L4_2 = {}
    A0_2._reward_widgets = L4_2
    L4_2 = 7
    if L2_2 == 2 then
      L5_2 = 130
      if L5_2 then
        goto lbl_25
      end
    end
    L5_2 = 100
    ::lbl_25::
    L6_2 = L3_2.size
    L6_2 = L6_2.width
    L7_2 = L5_2 * L2_2
    L7_2 = L6_2 - L7_2
    L8_2 = L2_2 - 1
    L8_2 = L4_2 * L8_2
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 / 2
    L8_2 = ipairs
    L9_2 = L1_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = MyGUI
      L13_2 = L13_2.LayoutManager
      L13_2 = L13_2.getInstancePtr
      L13_2 = L13_2()
      L14_2 = L13_2
      L13_2 = L13_2.loadLayout
      L15_2 = "ui/waterfall_offer/reward_cell.layout"
      L16_2 = ""
      L17_2 = L3_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = L13_2[1]
      L14_2 = {}
      L15_2 = L7_2
      L16_2 = 0
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.position = L14_2
      L14_2 = {}
      L15_2 = L5_2
      L16_2 = L13_2.size
      L16_2 = L16_2.height
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.size = L14_2
      L15_2 = L13_2
      L14_2 = L13_2.findWidget
      L16_2 = "bg_art"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = {}
      L16_2 = L5_2
      L17_2 = L13_2.size
      L17_2 = L17_2.height
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L14_2.size = L15_2
      L15_2 = L13_2
      L14_2 = L13_2.findWidget
      L16_2 = "reward_label"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L13_2
      L15_2 = L13_2.findWidget
      L17_2 = "reward_item"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = {}
      L17_2 = L5_2 - 51
      L17_2 = L17_2 - 43
      L17_2 = L17_2 / 2
      L18_2 = L15_2.position
      L18_2 = L18_2.top
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L15_2.position = L16_2
      L16_2 = "x"
      L17_2 = L12_2.count
      L16_2 = L16_2 .. L17_2
      L14_2.caption = L16_2
      L16_2 = 2
      L17_2 = L12_2.type
      L18_2 = L4_1.extra_reward_type
      L18_2 = L18_2.item
      if L17_2 == L18_2 then
        L16_2 = -7
        L17_2 = L10_1.fill_layout
        L18_2 = L15_2
        L19_2 = L12_2
        L17_2(L18_2, L19_2)
      else
        L17_2 = L12_2.type
        L18_2 = L4_1.extra_reward_type
        L18_2 = L18_2.skillpoints
        if L17_2 == L18_2 then
          L18_2 = L15_2
          L17_2 = L15_2.setUserString
          L19_2 = "drop_to"
          L20_2 = "heroes"
          L17_2(L18_2, L19_2, L20_2)
          L17_2 = L10_1.resource_cell
          L18_2 = L15_2
          L19_2 = L12_2
          L17_2(L18_2, L19_2)
        else
          L17_2 = L12_2.type
          L18_2 = L4_1.extra_reward_type
          L18_2 = L18_2.gems
          if L17_2 == L18_2 then
            L18_2 = L15_2
            L17_2 = L15_2.setUserString
            L19_2 = "resource"
            L20_2 = L12_2.resource_name
            L17_2(L18_2, L19_2, L20_2)
            L17_2 = L10_1.resource_cell
            L18_2 = L15_2
            L19_2 = L12_2
            L17_2(L18_2, L19_2)
          else
            L17_2 = L12_2.type
            L18_2 = L4_1.extra_reward_type
            L18_2 = L18_2.spaceport_attempts
            if L17_2 == L18_2 then
              L17_2 = application
              L17_2 = L17_2.resources
              L18_2 = L17_2
              L17_2 = L17_2.GetDelayedImage
              L19_2 = "gamedata/art/quests_icons/daily_quest_icon_spaceport.nxi"
              L17_2 = L17_2(L18_2, L19_2)
              L15_2.image = L17_2
            end
          end
        end
      end
      L17_2 = {}
      L18_2 = L15_2.position
      L18_2 = L18_2.left
      L19_2 = L15_2.size
      L19_2 = L19_2.width
      L18_2 = L18_2 + L19_2
      L18_2 = L18_2 + L16_2
      L19_2 = L14_2.position
      L19_2 = L19_2.top
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L14_2.position = L17_2
      L17_2 = L6_1.setup_button_click
      L18_2 = L13_2
      
      function L19_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_popup
        L2_3 = L13_2
        L3_3 = L12_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L17_2(L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A0_2._reward_widgets
      L19_2 = L15_2
      L17_2(L18_2, L19_2)
      L17_2 = L7_2 + L5_2
      L7_2 = L17_2 + L4_2
    end
  end
end

L12_1.update_rewards_panel = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.popup
  L5_2 = L3_2
  L4_2 = L3_2.get_baloon_pos
  L6_2 = A1_2.absoluteRect
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2.type
  L8_2 = L4_1.reward_type
  L8_2 = L8_2.item
  if L7_2 == L8_2 then
    L7_2 = {}
    L8_2 = L6_2.width
    L9_2 = 35
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.size = L7_2
    L7_2 = L7_1.get_item_name
    L8_2 = A2_2.id
    L7_2 = L7_2(L8_2)
    L5_2.caption = L7_2
    L7_2 = L7_1.get_item_descr
    L8_2 = A2_2.id
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L7_2 = A2_2.type
    L8_2 = L4_1.reward_type
    L8_2 = L8_2.gems
    if L7_2 == L8_2 then
      L7_2 = {}
      L8_2 = L6_2.width
      L9_2 = 35
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.size = L7_2
      L7_2 = TRSTR
      L7_2 = L7_2.gems
      L5_2.caption = L7_2
      L7_2 = TRSTR
      L7_2 = L7_2["gems.descr"]
      L6_2.caption = L7_2
    else
      L7_2 = A2_2.type
      L8_2 = L4_1.extra_reward_type
      L8_2 = L8_2.skillpoints
      if L7_2 == L8_2 then
        L7_2 = {}
        L8_2 = L6_2.width
        L9_2 = 25
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L6_2.size = L7_2
        L7_2 = TRSTR
        L7_2 = L7_2["high_hero_packs.skillpoints.text"]
        L5_2.caption = L7_2
        L7_2 = TRSTR
        L7_2 = L7_2["high_hero_packs.skillpoints.descr"]
        L6_2.caption = L7_2
      else
        L7_2 = A2_2.type
        L8_2 = L4_1.extra_reward_type
        L8_2 = L8_2.spaceport_attempts
        if L7_2 == L8_2 then
          L7_2 = {}
          L8_2 = L6_2.width
          L9_2 = 5
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L6_2.size = L7_2
          L7_2 = TRSTR
          L7_2 = L7_2["spaceport.add_attempts.hint"]
          L5_2.caption = L7_2
          L6_2.caption = ""
        else
          L7_2 = A2_2.type
          L8_2 = L4_1.reward_type
          L8_2 = L8_2.pet_fragments
          if L7_2 == L8_2 then
            L7_2 = {}
            L8_2 = L6_2.width
            L9_2 = 25
            L7_2[1] = L8_2
            L7_2[2] = L9_2
            L6_2.size = L7_2
            L7_2 = TRSTR
            L7_2 = L7_2.pet_fragments
            L5_2.caption = L7_2
            L7_2 = TRSTR
            L7_2 = L7_2["pet_fragments.descr"]
            L6_2.caption = L7_2
          end
        end
      end
    end
  end
  L7_2 = L6_2.top
  L8_2 = L6_2.height
  L7_2 = L7_2 + L8_2
  L9_2 = L3_2
  L8_2 = L3_2.show
  L11_2 = L3_2
  L10_2 = L3_2.resize
  L12_2 = 0
  L14_2 = L3_2
  L13_2 = L3_2.findWidget
  L15_2 = "content"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.height
  L13_2 = L7_2 - L13_2
  L14_2 = L4_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end

L12_1.show_popup = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A2_2 then
    return
  end
  L6_2 = A5_2.waterfall_spaceport_attempts
  if L6_2 then
    L6_2 = {}
    L7_2 = "instant_purchase_by_real"
    L6_2.k2 = "waterfall_offer"
    L6_2.type = "spaceport_attempts"
    L8_2 = A5_2.waterfall_spaceport_attempts
    L6_2.count = L8_2
    L6_2[1] = L7_2
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.send_event
    L9_2 = "gain"
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = ipairs
  L7_2 = A0_2._reward_widgets
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.isUserString
    L13_2 = "drop_to"
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L6_1.drop_rewards_widget
      L12_2 = L10_2
      L13_2 = A2_2
      L11_2(L12_2, L13_2)
    else
      L12_2 = L10_2
      L11_2 = L10_2.isUserString
      L13_2 = "resource"
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.drop_resource
        L13_2 = A2_2
        L14_2 = L10_2
        L16_2 = L10_2
        L15_2 = L10_2.getUserString
        L17_2 = "resource"
        L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
end

L12_1.drop_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.get_locker
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.locker = L4_2
    L6_2 = L6_1.absolute_center
    L7_2 = A2_2
    L6_2 = L6_2(L7_2)
    L5_2.start_pos = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.get_diff
    L6_2 = L6_2(L7_2)
    L5_2.count = L6_2
    L6_2 = A0_2.scene
    L7_2 = L6_2
    L6_2 = L6_2.drop_resource
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.remove_locker
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
end

L12_1.drop_resource = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.get_rewards = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.title_text = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.update_data = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L12_1.pre_donate = L13_1
return L12_1
